# opencode-provider-nvidia-nim

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![OpenCode Provider](https://img.shields.io/badge/OpenCode-Provider-blue.svg)](https://github.com/NezerkC/opencode-provider-nvidia-nim)
[![Models](https://img.shields.io/badge/NVIDIA%20NIM-42%2B%20Models-76B900.svg?logo=nvidia)](https://build.nvidia.com)

**NVIDIA NIM provider for OpenCode** — 42+ free models via [build.nvidia.com](https://build.nvidia.com).

No credit card needed. OpenAI-compatible endpoint. ~40 RPM rate limit on the free tier.

## Features

- **42+ models**: DeepSeek V4 Pro, Nemotron 3 Ultra/Super, Mistral Large 3 675B, Llama 4, Qwen 3.5, Gemma 4, GLM 5.1, and more
- **Vision models**: Llama 3.2 11B/90B Vision
- **Embedding models**: NV-Embed, BGE-M3, Arctic-Embed
- **Free**: NVIDIA API Trial — no billing setup required
- **OpenAI-compatible**: Works with any tool that supports OpenAI's API format
- **gentle-ai integration**: Optimized model assignments for every SDD phase
- **1M context**: Nemotron 3 models support up to 1M tokens

## Installation

### Prerequisites

- OpenCode installed
- [NVIDIA NIM API key](https://build.nvidia.com) (free, `nvapi-...` format)
- `@ai-sdk/openai-compatible` npm package

```bash
npm install -g @ai-sdk/openai-compatible
```

### Quick Install

```powershell
# Windows
git clone https://github.com/NezerkC/opencode-provider-nvidia-nim.git
cd opencode-provider-nvidia-nim
.\install.ps1 -ApiKey "nvapi-..."
```

```bash
# macOS / Linux
git clone https://github.com/NezerkC/opencode-provider-nvidia-nim.git
cd opencode-provider-nvidia-nim
export NVIDIA_NIM_API_KEY="nvapi-..."
bash install.sh
```

### gentle-ai Integration

```powershell
.\install-gentle-ai.ps1
```

This updates your gentle-ai SDD phase agents with optimized NVIDIA NIM models.

## Usage

Reference models as `nvidia-nim/<model-id>` in your OpenCode config:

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

### For gentle-ai SDD Orchestrator

Recommended phase assignments (set automatically by `install-gentle-ai.ps1`):

| Phase | Model | Why |
|-------|-------|-----|
| Orchestrator / Coding | `deepseek-ai/deepseek-v4-pro` | Fast, strong coding |
| Review / Verify | `mistralai/mistral-large-3-675b-instruct-2512` | 675B in 1.5s |
| Heavy Review | `nvidia/nemotron-3-ultra-550b-a55b` | 550B, 1M context |
| Structured Review | `nvidia/nemotron-3-super-120b-a12b` | Great for judgment-day |
| Fast Reasoning | `nvidia/nemotron-3-nano-omni-30b-a3b-reasoning` | 1.8s, good for archive |
| Quick / Cheap | `z-ai/glm-5.1` | 2.8s, solid general |

## Manual Configuration

If you prefer to configure manually, add this to your `~/.config/opencode/opencode.json`:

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

Set your API key:

```bash
# PowerShell
[Environment]::SetEnvironmentVariable("NVIDIA_NIM_API_KEY", "nvapi-...", "User")

# Bash (add to ~/.bashrc)
export NVIDIA_NIM_API_KEY="nvapi-..."
```

## Model List

### Coding & General

| Model | Latency | Context |
|-------|---------|---------|
| `deepseek-ai/deepseek-v4-pro` | ~3.7s | 128K |
| `z-ai/glm-5.1` | ~2.8s | 128K |
| `mistralai/codestral-22b-instruct-v0.1` | ~2s | 32K |
| `ibm/granite-34b-code-instruct` | ~3s | 8K |
| `google/codegemma-7b` | ~1s | 8K |

### Review & Analysis

| Model | Latency | Params | Context |
|-------|---------|--------|---------|
| `mistralai/mistral-large-3-675b-instruct-2512` | ~1.5s | 675B | 128K |
| `nvidia/nemotron-3-ultra-550b-a55b` | ~14.5s | 550B | **1M** |
| `nvidia/nemotron-3-super-120b-a12b` | ~3.6s | 120B | **1M** |
| `qwen/qwen3.5-397b-a17b` | ~4.1s | 397B | 128K |
| `nvidia/nemotron-3-nano-omni-30b-a3b-reasoning` | ~1.8s | 30B | 128K |

### Vision

| Model | Context |
|-------|---------|
| `meta/llama-3.2-11b-vision-instruct` | 128K |
| `meta/llama-3.2-90b-vision-instruct` | 128K |

### Small & Fast

| Model | Latency | Params |
|-------|---------|--------|
| `microsoft/phi-4-mini-instruct` | ~0.5s | 5B |
| `google/gemma-4-31b-it` | ~1s | 31B |
| `stepfun-ai/step-3.7-flash` | ~1s | ? |

### Embeddings

| Model | Dimensions | Context |
|-------|-----------|---------|
| `nvidia/nv-embed-v1` | 1024 | 4K |
| `nvidia/nv-embedqa-e5-v5` | 1024 | 4K |
| `baai/bge-m3` | 1024 | 4K |

## API Details

- **Endpoint**: `https://integrate.api.nvidia.com/v1`
- **Auth**: Bearer token (`nvapi-...`)
- **Rate limit**: ~40 RPM (free tier)
- **Pricing**: Free (NVIDIA API Trial)
- **Compatibility**: Full OpenAI-compatible API
- **Cold start**: Large models take 10-15s on first request

## License

MIT
