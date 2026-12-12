// Socket-free adapter to the same backend route and proof-check functions.
// Started by smoke-server.py --stdio from the pinned engine checkout.
import fs from 'node:fs/promises';
import path from 'node:path';
import { pathToFileURL } from 'node:url';
import readline from 'node:readline';
const engine = process.cwd();
const load = name => import(pathToFileURL(path.join(engine, 'server/src', name)).href);
const { requireGame, gameDataFilePath } = await load('gameData.ts');
const { startInstance, getInstance, stopInstance, touchInstance } = await load('lean/leanInstances.ts');
const { checkProof } = await load('lean/proofCheck.ts');
const active = new Set();
console.log = (...args) => console.error(...args);
async function request(url, data, method) {
  let match;
  if ((match = url.match(/^\/api\/data\/([^/]+)\/([^/]+)\/(.+)$/))) {
    const [, owner, repo, resource] = match;
    const game = requireGame(owner, repo, { status(code) { throw new Error(`Route returned ${code}`); } });
    const file = resource.startsWith('level/')
      ? `level__${resource.split('/')[1]}__${resource.split('/')[2]}.json`
      : `${resource}.json`;
    return JSON.parse(await fs.readFile(gameDataFilePath(game, file), 'utf8'));
  }
  if ((match = url.match(/^\/api\/lean\/start\/([^/]+)\/([^/]+)$/))) {
    const [, owner, repo] = match;
    const game = requireGame(owner, repo, { status(code) { throw new Error(`Route returned ${code}`); } });
    const instance = startInstance(game, { owner, repo });
    active.add(instance.id);
    return { id: instance.id };
  }
  if ((match = url.match(/^\/api\/lean\/instances\/([^/]+)(\/check)?$/))) {
    const [, id, check] = match;
    if (check) {
      const instance = getInstance(id);
      if (!instance) throw new Error('Lean session expired; open a new student session.');
      // Match the HTTP route: active checks keep the Lean session alive.
      touchInstance(id);
      return checkProof({ ...data, instance });
    }
    if (method === 'DELETE') { stopInstance(id); active.delete(id); return { id }; }
  }
  throw new Error(`Unsupported smoke request: ${method} ${url}`);
}
try {
  for await (const line of readline.createInterface({ input: process.stdin })) {
    try {
      const { url, data, method } = JSON.parse(line);
      process.stdout.write(JSON.stringify({ value: await request(url, data, method) }) + '\n');
    } catch (error) {
      process.stdout.write(JSON.stringify({ error: String(error.stack ?? error) }) + '\n');
    }
  }
} finally {
  for (const id of active) stopInstance(id);
  process.exit(0);
}
