import assert from 'node:assert/strict';
import { once } from 'node:events';
import { test } from 'node:test';
import { createDispatchServer } from '../lib/server.mjs';

test('GET /api/config returns the direct download URL as JSON', async (t) => {
  const server = createDispatchServer();
  server.listen(0, '127.0.0.1');
  await once(server, 'listening');
  t.after(() => new Promise((resolve) => server.close(resolve)));

  const response = await fetch(`http://127.0.0.1:${server.address().port}/api/config`, { redirect: 'manual' });
  assert.equal(response.status, 200);
  assert.match(response.headers.get('content-type') ?? '', /^application\/json(?:\s*;|$)/i);
  assert.deepEqual(await response.json(), {
    url: 'https://www.dropbox.com/scl/fi/cnqlrwd80f4etxg6cwj9t/Optima8.json?rlkey=krctoxy8b02gwuah3g95mmc4r&dl=1'
  });
});
