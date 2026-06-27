// inject-gentle-ai.js — Update gentle-ai phase assignments for NVIDIA NIM provider
// Usage: node inject-gentle-ai.js <config-path> <assignments-path> [provider-id]
const fs = require('fs');

const configPath = process.argv[2];
const assignPath = process.argv[3];
const providerId = process.argv[4] || 'nvidia-nim';

if (!configPath || !assignPath) {
  console.error('Usage: node inject-gentle-ai.js <config-path> <assignments-path> [provider-id]');
  process.exit(1);
}

const config = JSON.parse(fs.readFileSync(configPath, 'utf-8'));
const assignFile = JSON.parse(fs.readFileSync(assignPath, 'utf-8'));
const assignments = assignFile.assignments;

if (!config.agent) config.agent = {};

let updated = 0;
for (const [agentName, assign] of Object.entries(assignments)) {
  if (!config.agent[agentName]) continue;

  let modelId = assign.model;
  // Strip any existing prefix to get raw model ID
  const parts = modelId.split('/');
  const rawModel = parts.length >= 2 ? parts.slice(1).join('/') : modelId;

  config.agent[agentName].model = providerId + '/' + rawModel;
  if (assign.variant) config.agent[agentName].variant = assign.variant;
  updated++;
}

fs.writeFileSync(configPath, JSON.stringify(config, null, 2) + '\n');
console.log('Updated ' + updated + ' gentle-ai agents in ' + configPath);
