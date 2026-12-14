import server from '../netlify/server/index.mjs';

const port = Number(process.env.PORT ?? 8787);
server.listen(port, '127.0.0.1', () => {
  console.log(`Blue Hour is serving ws://127.0.0.1:${server.address().port}/api/dispatch`);
});
