---
name: calling-nemotron-nim
description: Use when calling NVIDIA Nemotron models via NIM endpoints on build.nvidia.com. Covers auth, base URL, model selection, and OpenAI-compatible client usage.
---

# Calling Nemotron NIM

NVIDIA hosts Nemotron models as NIMs (NVIDIA Inference Microservices). They are OpenAI-compatible — use the OpenAI SDK with a custom `base_url`.

## Endpoint & auth

- **Base URL:** `https://integrate.api.nvidia.com/v1`
- **Auth:** `NVIDIA_API_KEY` env var (get one at build.nvidia.com)

## Client setup

```python
import os
from openai import OpenAI

client = OpenAI(
    base_url="https://integrate.api.nvidia.com/v1",
    api_key=os.environ["NVIDIA_API_KEY"],
)
```

## Model selection

**Look up the current model ID on build.nvidia.com — do not guess.** The catalog updates frequently.

General guidance for picking a tier:
- **Nemotron Nano** — small, fast, cheap. Default for summarization, classification, routing.
- **Nemotron Super** — balanced quality and latency.
- **Nemotron Ultra** — highest quality, larger latency.
- **Nemotron Omni** — multimodal (text/image/video/speech in, text out).

If the user does not specify a size, default to Nano.

## Common pattern: chat completion

```python
response = client.chat.completions.create(
    model="<paste current model id from build.nvidia.com>",
    messages=[{"role": "user", "content": prompt}],
    temperature=0.2,
)
print(response.choices[0].message.content)
```

## Streaming

```python
stream = client.chat.completions.create(
    model="...",
    messages=[{"role": "user", "content": prompt}],
    stream=True,
)
for chunk in stream:
    print(chunk.choices[0].delta.content or "", end="", flush=True)
```

## When this skill applies

The user mentions any of: Nemotron, NIM, build.nvidia.com, NVIDIA API, NVIDIA inference. If model size is unspecified, default to Nano.
