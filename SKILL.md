---
name: nvidia-nim
description: NVIDIA NIM provider for OpenCode — 42+ free models via build.nvidia.com. Use for any LLM task: coding, review, analysis, embeddings. OpenAI-compatible, no credit card needed.
trigger: nvidia nim, nvidia ním, nvidia api, nvidia provider, build.nvidia.com, integrate.api.nvidia.com
---

# NVIDIA NIM — OpenCode Provider

Free access to 42+ NVIDIA-hosted models via `integrate.api.nvidia.com/v1` (OpenAI-compatible endpoint). Get an API key at [build.nvidia.com](https://build.nvidia.com) — no credit card required, ~40 RPM rate limit.

## Quick Install

### 1. Install the npm dependency

```bash
npm install -g @ai-sdk/openai-compatible
```

### 2. Run the installer

```powershell
# Windows
.\install.ps1 -ApiKey "nvapi-..."

# Unix
bash install.sh --api-key "nvapi-..."
```

Or set the env var and let the script pick it up:

```bash
export NVIDIA_NIM_API_KEY="nvapi-..."
.\install.ps1
```

### 3. (Optional) Update gentle-ai assignments

```powershell
.\install-gentle-ai.ps1
```

### 4. Restart OpenCode

## Quick Start

Once installed, reference models as `nvidia-nim/<model-id>` in your agent config:

```json
{
  "agent": {
    "build": {
      "model": "nvidia-nim/deepseek-ai/deepseek-v4-pro",
      "variant": "max"
    }
  }
}
```

## Recommended Models

### Coding (apply, explore, tasks)

| Model | Latency | Params | Why |
|-------|---------|--------|-----|
| `deepseek-ai/deepseek-v4-pro` | ~3.7s | MoE | Best general coding |
| `z-ai/glm-5.1` | ~2.8s | ? | Fast, solid reasoning |
| `mistralai/codestral-22b-instruct-v0.1` | ~2s | 22B | Code-focused |
| `ibm/granite-34b-code-instruct` | ~3s | 34B | Enterprise code |

### Review & Verification (verify, judge, review-*)

| Model | Latency | Params | Why |
|-------|---------|--------|-----|
| `mistralai/mistral-large-3-675b-instruct-2512` | **~1.5s** | 675B | Best review model, extremely fast |
| `nvidia/nemotron-3-super-120b-a12b` | ~3.6s | 120B | Excellent for structured review |
| `nvidia/nemotron-3-ultra-550b-a55b` | ~14.5s | 550B | Deep analysis, 1M context |
| `qwen/qwen3.5-397b-a17b` | ~4.1s | 397B | Thorough analysis |

### Design & Planning (design, propose, archive)

| Model | Latency | Params | Why |
|-------|---------|--------|-----|
| `nvidia/nemotron-3-super-120b-a12b` | ~3.6s | 120B | Structured thinking |
| `nvidia/nemotron-3-nano-omni-30b-a3b-reasoning` | ~1.8s | 30B | Fast reasoning |
| `meta/llama-4-maverick-17b-128e-instruct` | ~2s | 17B | General planning |

### Fast & Cheap (explore-cheap, archive-cheap, etc.)

| Model | Latency | Params | Why |
|-------|---------|--------|-----|
| `google/gemma-4-31b-it` | ~1s | 31B | Fast general |
| `microsoft/phi-4-mini-instruct` | ~0.5s | 5B | Ultra-fast |
| `stepfun-ai/step-3.7-flash` | ~1s | ? | Fast flash model |

## All Available Models

| Model ID | Family | Context |
|----------|--------|---------|
| `deepseek-ai/deepseek-v4-pro` | DeepSeek | 128K |
| `deepseek-ai/deepseek-v4-flash` | DeepSeek | 128K |
| `deepseek-ai/deepseek-coder-6.7b-instruct` | DeepSeek | 32K |
| `z-ai/glm-5.1` | GLM | 128K |
| `01-ai/yi-large` | Yi | 32K |
| `moonshotai/kimi-k2.6` | Kimi | 128K |
| `minimaxai/minimax-m3` | MiniMax | 128K |
| `qwen/qwen3.5-397b-a17b` | Qwen | 128K |
| `qwen/qwen3.5-122b-a10b` | Qwen | 128K |
| `qwen/qwen3-next-80b-a3b-instruct` | Qwen | 128K |
| `stepfun-ai/step-3.7-flash` | Step | 128K |
| `stepfun-ai/step-3.5-flash` | Step | 128K |
| `nvidia/nemotron-3-ultra-550b-a55b` | Nemotron | **1M** |
| `nvidia/nemotron-3-super-120b-a12b` | Nemotron | **1M** |
| `nvidia/nemotron-3-nano-omni-30b-a3b-reasoning` | Nemotron | 128K |
| `nvidia/llama-3.3-nemotron-super-49b-v1.5` | Nemotron | 128K |
| `nvidia/llama-3.1-nemotron-70b-instruct` | Nemotron | 128K |
| `nvidia/nemotron-4-340b-instruct` | Nemotron | 128K |
| `mistralai/mistral-large-3-675b-instruct-2512` | Mistral | 128K |
| `mistralai/mistral-medium-3.5-128b` | Mistral | 128K |
| `mistralai/mistral-small-4-119b-2603` | Mistral | 128K |
| `mistralai/codestral-22b-instruct-v0.1` | Mistral | 32K |
| `mistralai/mixtral-8x22b-v0.1` | Mistral | 64K |
| `meta/llama-4-maverick-17b-128e-instruct` | Llama | 128K |
| `meta/llama-3.3-70b-instruct` | Llama | 128K |
| `meta/llama-3.1-70b-instruct` | Llama | 128K |
| `meta/llama-3.2-11b-vision-instruct` | Llama (vision) | 128K |
| `meta/llama-3.2-90b-vision-instruct` | Llama (vision) | 128K |
| `google/gemma-4-31b-it` | Gemma | 32K |
| `google/gemma-4-26b-a4b-it` | Gemma | 32K |
| `google/gemma-3-12b-it` | Gemma | 32K |
| `google/codegemma-7b` | Gemma (code) | 8K |
| `microsoft/phi-4-mini-instruct` | Phi | 32K |
| `ibm/granite-34b-code-instruct` | Granite | 8K |
| `ibm/granite-8b-code-instruct` | Granite | 8K |
| `bigcode/starcoder2-15b` | StarCoder | 4K |
| `writer/palmyra-creative-122b` | Palmyra | 32K |
| `databricks/dbrx-instruct` | DBRX | 32K |
| `nvidia/nv-embed-v1` | Embedding | 4K |
| `nvidia/nv-embedqa-e5-v5` | Embedding | 4K |
| `baai/bge-m3` | Embedding | 4K |

## Manual Config

Add this to your `~/.config/opencode/opencode.json`:

```json
{
  "provider": {
    "nvidia-nim": {
      "npm": "@ai-sdk/openai-compatible",
      "name": "NVIDIA NIM",
      "api": "",
      "env": ["NVIDIA_NIM_API_KEY"],
      "options": {
        "baseURL": "https://integrate.api.nvidia.com/v1",
        "apiKey": "$NVIDIA_NIM_API_KEY"
      }
    }
  }
}
```

Set your API key in the environment:

```bash
# PowerShell
$env:NVIDIA_NIM_API_KEY="nvapi-..."
[Environment]::SetEnvironmentVariable("NVIDIA_NIM_API_KEY", "nvapi-...", "User")

# Bash
export NVIDIA_NIM_API_KEY="nvapi-..."
```

## gentle-ai Integration

For automatic gentle-ai phase assignments, run:

```powershell
.\install-gentle-ai.ps1
```

Or manually update your agents:

| Phase | Recommended Model |
|-------|------------------|
| orchestrator | `nvidia-nim/deepseek-ai/deepseek-v4-pro` |
| sdd-apply | `nvidia-nim/deepseek-ai/deepseek-v4-pro` |
| sdd-verify | `nvidia-nim/mistralai/mistral-large-3-675b-instruct-2512` |
| jd-judge-a | `nvidia-nim/nvidia/nemotron-3-super-120b-a12b` |
| jd-judge-b | `nvidia-nim/mistralai/mistral-large-3-675b-instruct-2512` |
| sdd-design | `nvidia-nim/nvidia/nemotron-3-super-120b-a12b` |

## API Details

- **Endpoint**: `https://integrate.api.nvidia.com/v1`
- **Auth**: Bearer token with `nvapi-` prefix key
- **Rate limit**: ~40 requests per minute (free tier)
- **Pricing**: **Free** (NVIDIA API Trial — no credit card required)
- **Compatibility**: 100% OpenAI-compatible (`/v1/chat/completions`, `/v1/models`, `/v1/embeddings`)
- **Cold start**: Larger models (550B+) may take 10-15s on first request. Subsequent requests are faster.

## Links

- [build.nvidia.com](https://build.nvidia.com) — Get API key & browse models
- [NVIDIA API Trial Terms](https://assets.ngc.nvidia.com/products/api-catalog/legal/NVIDIA%20API%20Trial%20Terms%20of%20Service.pdf)
- [NVIDIA NIM Documentation](https://docs.nvidia.com/nim/)
- [@ai-sdk/openai-compatible](https://www.npmjs.com/package/@ai-sdk/openai-compatible)
