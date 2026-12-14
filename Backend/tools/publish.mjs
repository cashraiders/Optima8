import { spawnSync } from 'node:child_process';
import { access, copyFile, rename, writeFile } from 'node:fs/promises';
import { fileURLToPath } from 'node:url';
import { setTimeout as sleep } from 'node:timers/promises';

const backend = fileURLToPath(new URL('../', import.meta.url));
const ios = new URL('../../SteakCards/', import.meta.url);
const cli = ['--yes', 'netlify-cli@27.20.1'];

function run(command, args, capture = false) {
  const result = spawnSync(command, args, {
    cwd: backend, encoding: 'utf8', stdio: capture ? ['inherit', 'pipe', 'inherit'] : 'inherit'
  });
  if (result.error) throw result.error;
  if (result.status !== 0) throw new Error(`${command} exited with status ${result.status}.`);
  return result.stdout;
}

async function checkDispatch(endpoint) {
  await new Promise((resolve, reject) => {
    const socket = new WebSocket(endpoint);
    const timer = setTimeout(() => { socket.close(); reject(new Error('Dispatch handshake timed out.')); }, 12_000);
    socket.onopen = () => socket.send('subscribe/1');
    socket.onmessage = ({ data }) => {
      try {
        const packet = JSON.parse(data);
        if (packet.version !== 1 || packet.type !== 'daily-dispatch' || !packet.dispatch?.id?.startsWith('blue-hour-')) {
          throw new Error('Unrecognized dispatch response.');
        }
        resolve();
      } catch (error) { reject(error); }
      clearTimeout(timer);
      socket.close();
    };
    socket.onclose = () => { clearTimeout(timer); reject(new Error('Dispatch connection closed.')); };
    socket.onerror = () => { clearTimeout(timer); reject(new Error('The deployment has not answered the WebSocket yet.')); };
  });
}

async function waitForDispatch(endpoint) {
  for (let attempt = 1; attempt <= 6; attempt++) {
    try { await checkDispatch(endpoint); return; } catch (error) {
      if (attempt === 6) throw error;
      await sleep(2500);
    }
  }
}

async function publish() {
  if (Number(process.versions.node.split('.')[0]) < 24) throw new Error('Install Node.js 24 or later to publish the dispatch.');
  run('npm', ['ci', '--ignore-scripts', '--no-fund', '--no-audit']);
  run('npm', ['test']);
  run('npx', [...cli, 'deploy', '--prod']);
  const status = JSON.parse(run('npx', [...cli, 'status', '--json'], true));
  const site = status.siteData?.['site-url'];
  if (!status.linked || !site) throw new Error('Netlify did not return a linked production URL.');
  const endpoint = new URL('/api/dispatch', site);
  if (endpoint.protocol !== 'https:' || endpoint.username || endpoint.password) throw new Error('A secure production domain is required.');
  endpoint.protocol = 'wss:';
  await waitForDispatch(endpoint);
  const body = JSON.stringify({ endpoint: endpoint.href }, null, 2) + '\n';
  let destination = new URL('../BlueWireHost.json', import.meta.url);
  try {
    await access(new URL('BlueWireBoard.swift', ios));
    await copyFile(new URL('../lib/menu.json', import.meta.url), new URL('BlueWireMenu.json', ios));
    destination = new URL('BlueWireHost.json', ios);
  } catch (error) {
    if (error.code !== 'ENOENT') throw error;
  }
  const temp = new URL(`${destination.href}.new`);
  await writeFile(temp, body);
  await rename(temp, destination);
  console.log(`Dispatch verified at ${endpoint.href}\nSaved ${fileURLToPath(destination)}`);
  if (destination.pathname.startsWith(ios.pathname)) console.log('Build or archive the iPhone app in Xcode.');
  else console.log('Copy BlueWireHost.json into the iPhone SteakCards source folder, then rebuild the app.');
}

publish().catch((error) => { console.error(error.message); process.exitCode = 1; });
