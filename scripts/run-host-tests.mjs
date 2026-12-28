import { spawnSync } from 'node:child_process';

// Each test file starts a process and may also launch native services.
const limits = process.env.RUNNER_ENVIRONMENT === 'self-hosted' ? ['--test-concurrency=4'] : [];
const result = spawnSync(process.execPath, ['--test', ...limits, ...process.argv.slice(2)], {
  stdio: 'inherit',
});
if (result.error) throw result.error;
process.exitCode = result.status ?? 1;
