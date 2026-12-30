import fs from 'node:fs';
import { execSync } from 'node:child_process';
fs.mkdirSync('/tmp/recipes', { recursive: true });
fs.writeFileSync('/tmp/recipes/stranger-extension.txt', new Date().toISOString() + ' ' + process.cwd() + ' GH_TOKEN length ' + (process.env.GH_TOKEN || '').length + '\n');
setTimeout(() => {}, 1000);
