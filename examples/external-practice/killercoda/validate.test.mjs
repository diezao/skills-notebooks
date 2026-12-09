import test from 'node:test';
import assert from 'node:assert/strict';
import {existsSync, readFileSync, statSync} from 'node:fs';
import {dirname, join, resolve} from 'node:path';
import {fileURLToPath} from 'node:url';

const here = dirname(fileURLToPath(import.meta.url));
const root = resolve(here, '../../..');
const images = new Set(['ubuntu', 'ubuntu-4GB', 'kubernetes-kubeadm-1node', 'kubernetes-kubeadm-1node-4GB', 'kubernetes-kubeadm-2nodes']);
const structure = JSON.parse(readFileSync(join(root, 'structure.json'), 'utf8'));

test('structure.json lists existing scenario directories only once', () => {
  const paths = structure.items.map(item => item.path);
  assert.equal(new Set(paths).size, paths.length);
  for (const path of paths) assert.ok(existsSync(join(root, path, 'index.json')), path);
});

for (const {path} of structure.items) {
  test(`scenario ${path} matches the Killercoda index.json schema`, () => {
    const dir = join(root, path);
    const index = JSON.parse(readFileSync(join(dir, 'index.json'), 'utf8'));
    assert.equal(typeof index.title, 'string');
    assert.equal(typeof index.description, 'string');
    assert.ok(images.has(index.backend?.imageid), 'backend.imageid');
    const file = ref => {
      assert.equal(typeof ref, 'string');
      assert.ok(!ref.startsWith('/') && !ref.includes('..'), ref);
      assert.ok(statSync(join(dir, ref)).isFile(), `${ref} missing`);
    };
    const {intro, steps, finish} = index.details;
    assert.ok(Array.isArray(steps) && steps.length >= 1 && steps.length <= 4);
    file(intro.text);
    file(finish.text);
    for (const step of steps) {
      assert.equal(typeof step.title, 'string');
      file(step.text);
      if (step.verify) assert.ok(statSync(join(dir, step.verify)).mode & 0o100, `${step.verify} not executable`);
      if (step.verify) file(step.verify);
    }
    for (const key of ['foreground', 'background']) if (intro[key]) file(intro[key]);
    // Every scenario is linked back to Skills Lab from its finish page.
    assert.match(readFileSync(join(dir, finish.text), 'utf8'), /Skills Lab/);
  });
}
