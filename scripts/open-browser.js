// Waits until the AU-LAB server answers, then opens it in the default browser.
// Used by start.bat so you do not have to type the address. Silent if the server never comes up.
import { spawn } from 'node:child_process';
import http from 'node:http';
import { config } from '../server/config.js';

const port = config.port;
const url = `http://localhost:${port}`;
const up = () => new Promise((resolve) => {
  const req = http.get({ host: '127.0.0.1', port, path: '/api/system/health', timeout: 1000 }, (res) => { res.resume(); resolve(res.statusCode === 200); });
  req.on('error', () => resolve(false));
  req.on('timeout', () => { req.destroy(); resolve(false); });
});

const deadline = Date.now() + 30_000;
let ready = false;
while (Date.now() < deadline && !(ready = await up())) await new Promise((r) => setTimeout(r, 500));
if (ready) {
  const [cmd, args] = process.platform === 'win32' ? ['cmd', ['/c', 'start', '', url]] : process.platform === 'darwin' ? ['open', [url]] : ['xdg-open', [url]];
  const child = spawn(cmd, args, { detached: true, stdio: 'ignore' });
  child.on('error', () => {}); // no browser available: ignore
  child.unref();
}
