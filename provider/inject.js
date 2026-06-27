// inject.js — Add NVIDIA NIM provider to opencode.json
// Usage: node inject.js <config-path> <models-path>
const fs = require('fs');

const configPath = process.argv[2];
const modelsPath = process.argv[3];

if (!configPath || !modelsPath) {
  console.error('Usage: node inject.js <config-path> <models-path>');
  process.exit(1);
}

const config = JSON.parse(fs.readFileSync(configPath, 'utf-8'));
const modelsDef = JSON.parse(fs.readFileSync(modelsPath, 'utf-8'));

if (!config.provider) config.provider = {};
config.provider['nvidia-nim'] = {
  npm: '@ai-sdk/openai-compatible',
  name: 'NVIDIA NIM',
  api: '',
  env: ['NVIDIA_NIM_API_KEY'],
  options: {
    apiKey: '$NVIDIA_NIM_API_KEY',
    baseURL: 'https://integrate.api.nvidia.com/v1'
  },
  models: modelsDef.models
};

fs.writeFileSync(configPath, JSON.stringify(config, null, 2) + '\n');
const count = Object.keys(modelsDef.models).length;
console.log('Injected ' + count + ' models into ' + configPath);
