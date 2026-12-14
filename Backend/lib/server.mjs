import { createServer } from 'node:http';
import { WebSocket, WebSocketServer } from 'ws';
import { dispatchAt } from './dispatch.mjs';

export const socketPath = '/api/dispatch';
const optima8Url = 'https://www.dropbox.com/scl/fi/cnqlrwd80f4etxg6cwj9t/Optima8.json?rlkey=krctoxy8b02gwuah3g95mmc4r&dl=1';

function sendJson(response, body) {
  response.writeHead(200, { 'Content-Type': 'application/json', 'Cache-Control': 'no-store' });
  response.end(JSON.stringify(body));
}

export function createDispatchServer(clock = Date.now) {
  const server = createServer((request, response) => {
    const path = request.url.split('?', 1)[0];
    if (request.method === 'GET' && path === '/api/config') {
      sendJson(response, { url: optima8Url });
      return;
    }
    if (request.method === 'GET' && path === '/api/health') {
      sendJson(response, { service: 'blue-hour-dispatch', version: 1 });
      return;
    }
    response.writeHead(request.url === socketPath ? 426 : 404, { 'Content-Type': 'text/plain' });
    response.end(request.url === socketPath ? 'WebSocket upgrade required.' : 'Route unavailable.');
  });
  const sockets = new WebSocketServer({ noServer: true, maxPayload: 512, perMessageDeflate: false });
  const subscribers = new Set();
  let midnightTimer;

  function publish(client) {
    if (client.readyState === WebSocket.OPEN) client.send(JSON.stringify(dispatchAt(clock())));
  }

  function scheduleMidnight() {
    if (subscribers.size === 0 || midnightTimer) return;
    const remaining = 86_400_000 - (clock() % 86_400_000);
    midnightTimer = setTimeout(() => {
      midnightTimer = undefined;
      for (const client of subscribers) publish(client);
      scheduleMidnight();
    }, remaining);
    midnightTimer.unref();
  }

  sockets.on('connection', (client) => {
    client.on('error', () => client.terminate());
    client.on('close', () => {
      subscribers.delete(client);
      if (subscribers.size === 0) {
        clearTimeout(midnightTimer);
        midnightTimer = undefined;
      }
    });
    client.on('message', (message, isBinary) => {
      if (isBinary || message.toString() !== 'subscribe/1') {
        client.close(1008, 'Expected subscribe/1');
        return;
      }
      subscribers.add(client);
      publish(client);
      scheduleMidnight();
    });
  });
  server.on('upgrade', (request, socket, head) => {
    if (request.url !== socketPath) {
      socket.end('HTTP/1.1 404 Not Found\r\nConnection: close\r\n\r\n');
      return;
    }
    sockets.handleUpgrade(request, socket, head, (client) => sockets.emit('connection', client));
  });
  server.on('close', () => {
    clearTimeout(midnightTimer);
    sockets.close();
  });
  return server;
}
