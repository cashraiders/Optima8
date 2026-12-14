import assert from 'node:assert/strict';
import { once } from 'node:events';
import { test } from 'node:test';
import { dispatchAt } from '../lib/dispatch.mjs';
import { createDispatchServer } from '../lib/server.mjs';

const firstNight = Date.UTC(2026, 11, 2);

test('The same edition lasts one UTC day, and every order is achievable in a three-ticket shift', () => {
  const edition = dispatchAt(firstNight);
  assert.equal(edition.validForSeconds, 86_400);
  assert.deepEqual(dispatchAt(firstNight + 86_399_999).dispatch, edition.dispatch);
  assert.equal(dispatchAt(firstNight + 86_399_999).validForSeconds, 1);
  const dates = Array.from({ length: 9 }, (_, i) => dispatchAt(firstNight + i * 86_400_000).dispatch);
  assert.equal(new Set(dates.map((item) => item.title)).size, dates.length);
  for (const item of dates) {
    assert.ok(item.target >= 1 && item.target <= 3);
    assert.ok(item.bonus > 0);
  }
  assert.notEqual(dispatchAt(firstNight + 86_400_000).dispatch.id, edition.dispatch.id);
});

test('A WebSocket subscribes, receives the midnight push, and rejects an unknown request', { timeout: 8000 }, async (t) => {
  const since = Date.now();
  const clock = () => firstNight + 86_399_250 + Date.now() - since;
  const server = createDispatchServer(clock);
  server.listen(0, '127.0.0.1');
  await once(server, 'listening');
  t.after(() => server.close());
  const port = server.address().port;
  const health = await fetch(`http://127.0.0.1:${port}/api/health`);
  assert.deepEqual(await health.json(), { service: 'blue-hour-dispatch', version: 1 });
  const socket = new WebSocket(`ws://127.0.0.1:${port}/api/dispatch`);
  t.after(() => socket.close());
  await once(socket, 'open');
  const initial = once(socket, 'message');
  socket.send('subscribe/1');
  const packet = JSON.parse((await initial)[0].data);
  assert.equal(packet.type, 'daily-dispatch');
  assert.equal(packet.version, 1);
  assert.deepEqual(packet.dispatch, dispatchAt(firstNight).dispatch);
  const pushed = JSON.parse((await once(socket, 'message'))[0].data);
  assert.deepEqual(pushed.dispatch, dispatchAt(firstNight + 86_400_000).dispatch);
  const close = once(socket, 'close');
  socket.send('unknown');
  assert.equal((await close)[0].code, 1008);
});
