# Muse Glimmer 1.5 30B Benchmark Matrix: Quantization x Hardware x Engine

![License: Apache-2.0](https://img.shields.io/badge/License-Apache--2.0-blue?style=flat-square) ![Stars](https://img.shields.io/github/stars/lifeidle/muse-glimmer-1.5-30b-benchmarks?style=flat-square) ![Last commit](https://img.shields.io/github/last-commit/lifeidle/muse-glimmer-1.5-30b-benchmarks?style=flat-square) ![65 data rows](https://img.shields.io/badge/65-data%20rows-blue?style=flat-square) ![5 engines](https://img.shields.io/badge/5-engines-purple?style=flat-square) ![9 charts](https://img.shields.io/badge/9-charts-orange?style=flat-square) ![7 quant families](https://img.shields.io/badge/7-quant%20families-green?style=flat-square)

[简体中文](README.md) · English

## Three steps: pick a model -> choose engine & quant -> read the runs

### 1. Pick a model: estimated score after quantization (shared first image)

> X = GGUF size, Y = estimated score after quantization (full score x tier fidelity). Filled = quant tier, hollow = full-precision baseline, dashed = 24GB single-GPU line.

**[▶ Interactive selector](assets/unified/local-quant/interactive.html)**: six-model comparison -> click through to this model's per-tier, per-provider fidelity; filter by provider / bit width / size / fidelity. Static image below is the offline fallback:

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/unified/local-quant/unified-quant-dark.png">
  <source media="(prefers-color-scheme: light)" srcset="assets/unified/local-quant/unified-quant-light.png">
  <img src="assets/unified/local-quant/unified-quant-light.png" alt="Estimated score after quantization: GGUF size x full score x fidelity">
</picture>

> Estimate = full score x tier fidelity; est is directional, not measured. Method in [data.json](assets/unified/local-quant/data.json).

### 2. Choose the engine & quant tier: match your VRAM

> All 65 runs laid out by **VRAM tier x engine family**: each cell shows count and representative speed range, colour is engine family, ⚠ special methodology (multi-GPU aggregate, derivative weights) excluded from ranges. **This image picks the engine and quant tier**; filter by tier / engine / quant -> [interactive hardware guide](assets/hardware-guide.html).

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/decision/hardware-map-dark.png">
  <source media="(prefers-color-scheme: light)" srcset="assets/decision/hardware-map.png">
  <img src="assets/decision/hardware-map.png" alt="Hardware lookup map: VRAM tier x engine family x speed range">
</picture>

### 3. Read each run (three-layer taxonomy)

> Each run carries three tags: **L1 hardware/VRAM** (what fits, bandwidth) x **L2 quantization** (quality loss and size) x **L3 engine/driver** (llama.cpp / vLLM / MLX / muse-inference + DFlash2 / INT8-KV / TP2 / KV quantization). 65 runs, 25 community/first-hand, 7 official/institutional; derivative weights (MLX 8-bit oQ8e repack) marked ⚠ and kept separate. Filter by any combination -> [offline matrix](assets/matrix3d.html); per-run configs and sources -> [BENCHMARKS](assets/BENCHMARKS.md).

**Online 4D selection -> [Quantization Selection Matrix 4D](https://models.specul.com/benchmark/matrix4d.html)**: pick a benchmark task, then narrow by model / VRAM tier / quant family / bit width / provider ruler. Cross-ruler splicing is direction-only.

**Keywords:** Muse Glimmer 1.5 benchmark, Muse-Glimmer-1.5-30B, Meta 30B local model, DFlash-2, INT4 QAT, NVFP4, GGUF, Unsloth UD v3.1, llama.cpp, vLLM, MLX, muse-inference, RTX 5090, 2x RTX 3090, M5 Pro, 1M context.

> Public "quant x hardware x engine" benchmarks for Muse Glimmer 1.5, using the same method as sister repos `lifeidle/qwen4-35b-a3b-benchmarks` and `lifeidle/mistral-5-nano-nemochonk-95b-benchmarks` — only the subject model differs. Every row is sourced; full per-run data: [BENCHMARKS.md](assets/BENCHMARKS.md).

**Start here: pick a route by tier**

| Tier | Preferred route | Representative decode | Key limit |
| --- | --- | --- | --- |
| **16GB** | llama.cpp Q4_K (lossless repack of Meta INT4 QAT) | 15.7 GB weights, Unsloth recommends 17GB+ | single-card floor |
| **24GB** | RTX 4090 512K context (INT4 QAT) | official 512K tier (1M needs vision offload to CPU) | weights + 1M KV ~22.1 GiB, +2.5–3.5 GiB buffers |
| **32GB** | RTX 5090 INT4 + DFlash2 | **271.8** tok/s @128 input (official) | 182.7 tok/s even at 128K input |
| **32GB NVFP4** | RTX 5090 NVFP4 + DFlash2 | 258.6 tok/s @128 (official) | Blackwell native only |
| **Unified (Mac)** | M5 Max muse-inference / M5 Pro llama.cpp Q4_K | 55.6 (M5 Max official) / 18.23 (M5 Pro first-hand) | M5 Pro full 1M KV uses 30.0 GB RSS |
| **Multi-GPU (2x3090)** | vLLM INT4 TP2 + DFlash2 | **553** code / 854 aggregate @C16 | TP2, not single GPU; aggregate never mixed |
| **Server reference** | A100 / MI300X (official) | 218.8 / 160.0 tok/s @128 | MI300X is AMD desktop proxy |

**Full detail (grouped by tier, descending by representative speed)**

| Tier | Hardware | Engine | Quant | Decode tok/s | Quality / conditions | Source |
| --- | --- | --- | --- | ---: | --- | --- |
| Multi | 2x RTX 3090 (TP2) | vLLM INT4 | Meta fractional INT4 glimmer_q4 | **553** code / 524 tool / 129 prose | KV pool 1.68M; 27/28 passed | [tonyd2wild](https://github.com/tonyd2wild/Muse-Glimmer-1.5-30B-vLLM-2x-RTX3090) |
| 32GB | RTX 5090 | muse-inference | INT4 QAT + DFlash2 | **271.8 @128 / 182.7 @128K** | official single-request peak | [Meta blog](https://research.meta.ai/blog/muse-glimmer-1-5) |
| 32GB | RTX 5090 | muse-inference | NVFP4 QAT + DFlash2 | 258.6 @128 / 162.1 @128K | official single request | [Meta blog](https://research.meta.ai/blog/muse-glimmer-1-5) |
| Server | A100 | muse-inference | INT4/NVFP4 + DFlash2 | 218.8 @128 / 114.9 @128K | datacenter reference | [Meta blog](https://research.meta.ai/blog/muse-glimmer-1-5) |
| Multi | 2x RTX 3090 | llama.cpp | Q4_K QAT GGUF + DFlash2 | 260 tool / 215 code / 189 reasoning / 88 prose | 1M KV pool; needle found @80K | [tonyd2wild](https://github.com/tonyd2wild/Muse-Glimmer-1.5-30B-2x-RTX3090) |
| 32GB | RTX 5090 | Unsloth | UD-Q4_K_XL | 170 | 99.90% QAT weights exact | [Unsloth](https://unsloth.ai/docs/models/muse-glimmer) |
| Server | AMD MI300X | muse-inference | INT4/NVFP4 + DFlash2 | 160.0 @128 / 81.1 @128K | AMD desktop proxy | [Meta blog](https://research.meta.ai/blog/muse-glimmer-1-5) |
| Unified | Apple M5 Max | muse-inference | INT4 QAT + DFlash2 | 55.6 @128 / 45.8 @128K | 8 tokens verified/step | [Meta blog](https://research.meta.ai/blog/muse-glimmer-1-5) |
| Unified | Apple M5 Pro 64GB | llama.cpp | Q4_K (Meta GGUF) | 18.23 @512 / 12.80 @128K | 50/50 quality suite; full 1M KV | [pratikgx](https://huggingface.co/datasets/pratikgx/muse-glimmer-15-30b-m5-pro-mac-mini-bench) |
| Unified | Apple M5 Pro 64GB | MLX | MLX 4-bit (QAD INT4) | 14.97 @512 / 12.07 @128K | 50/50; 1M KV 28.85 GB | [pratikgx](https://huggingface.co/datasets/pratikgx/muse-glimmer-15-30b-m5-pro-mac-mini-bench) |
| Unified | Apple M5 Pro 64GB | MLX | ⚠️ MLX 8-bit oQ8e | 9.83 @512 / 8.61 @128K | 50/50; fastest prefill 398 @16K | [pratikgx](https://huggingface.co/datasets/pratikgx/muse-glimmer-15-30b-m5-pro-mac-mini-bench) |
| Official | Server | vLLM / SGLang | BF16 weights | -- (quality) | AA index 34; DeepSWE 74.1 | [Meta card](https://huggingface.co/meta-models/Muse-Glimmer-1.5-30B) |

> Ranges in the map are representative, not one benchmark; ⚠ derivative weights and 2x3090 aggregate are excluded from single-stream ranges. Sources differ in prompt / KV precision / concurrency / context; strict comparison in [BENCHMARKS](assets/BENCHMARKS.md).

> Community data: Meta official throughput table, Unsloth official quantization fidelity, pratikgx M5 Pro three-build dataset, tonyd2wild two 2x3090 recipes. **Open an Issue / PR to share your run** — credit and raw data will be included.

## TL;DR

- **32GB single GPU -> RTX 5090 INT4 + DFlash2**: official 271.8 tok/s @128 input, still 182.7 at 128K ([Meta blog](https://research.meta.ai/blog/muse-glimmer-1-5)).
- **DFlash-2 gain depends on scenario**: draft acceptance code 45–51% / tool 57–61% / prose only 12–14%; the 88->215 jump is on high-repetition code ([tonyd2wild](https://github.com/tonyd2wild/Muse-Glimmer-1.5-30B-2x-RTX3090)).
- **1M context comes from KV quantization**: 13 global layers use q4_1, 1M KV only 4.06 GiB (13.0 GiB at f16), fits two 3090s ([tonyd2wild](https://github.com/tonyd2wild/Muse-Glimmer-1.5-30B-2x-RTX3090)).
- **On Mac, llama.cpp Q4_K is fastest**: M5 Pro 64GB 18.23 tok/s @512; all three builds (llama.cpp / MLX 4-bit / MLX 8-bit) fit full 1M KV and score 50/50 on the quality suite ([pratikgx](https://huggingface.co/datasets/pratikgx/muse-glimmer-15-30b-m5-pro-mac-mini-bench)).
- **Unsloth UD-Q4_K_XL 170 tok/s @RTX 5090**: 15.69 GB, 99.90% weights exact vs Meta QAT checkpoint; UD 13-tier Top-1 88.87–98.60% ([Unsloth](https://unsloth.ai/docs/models/muse-glimmer)).
- **Official AA index 34 / DeepSWE 74.1**: 15 of 17 benchmarks are best-in-class; 66.2K output tokens/task, 68% fewer than Qwen4-35B-A3B (205.1K) ([Meta card](https://huggingface.co/meta-models/Muse-Glimmer-1.5-30B)).
- **Apache 2.0**: weights and the muse-inference engine are open source and commercially usable.
- **Community first-hand runs across 6 platforms** (65 runs, two sweeps on 2026-12-19): NVIDIA / Apple / AMD / Intel Arc / Ascend NPU / server cards. Representative: RTX 5090 NVFP4 full 1M 341-376 tok/s ([mxfp0](https://github.com/mxfp0/Muse-Glimmer-1.5-30B-NVFP4-RTX-5090)), RTX PRO 6000 single-stream 171.9 ([thehenrylabsdev](https://github.com/thehenrylabsdev/muse-glimmer-1.5-benchmark)), single V100 16GB full-VRAM DFlash 331 ([VoltaXceed](https://github.com/wjsghk7664/VoltaXceed-Dense)), Intel Arc B65 DFlash 85.8 ([xe-serve](https://github.com/SergiioB/xe-serve/issues/209)), Ascend 950 NPU MXFP8+DFlash 258.8 ([SGLang](https://github.com/sgl-project/sglang/issues/59629)), M2 Pro 16GB 22-34 ([VibeCodyH](https://github.com/VibeCodyH/glimmer15-16gb-mac)) - see [wave 1](assets/community/github-2026-12-19/README.md) / [wave 2](assets/community/github-2026-12-19b/README.md) archives.

**Aliases:**

| Form | Meaning |
| --- | --- |
| `Muse-Glimmer-1.5-30B` | Official HF repo name (BF16 full precision) |
| `Muse Glimmer 1.5` | Official product name (Meta Superintelligence Labs) |
| `Muse-Glimmer-1.5-30B-GGUF` | Official GGUF (INT4 Q4_K + mmproj + DFlash-2 drafter) |
| `Muse-Glimmer-1.5-30B-NVFP4` | Official NVFP4 QAT (Blackwell) |
| `Muse-Glimmer-1.5-30B-INT4` | Official INT4 QAT (for engine authors / custom converters) |

### Key charts: author & community benchmarks

Per-tier quality cost in section 2; cross-model quality in the panorama above and [decision tool](assets/decision.html). The 8 charts below mirror the layout of the sister repos, with data from Meta official / Unsloth / pratikgx / tonyd2wild first-hand sources.

**1) Concurrent requests vs per-request speed**

<picture><source media="(prefers-color-scheme: dark)" srcset="assets/author/dark/concurrency.svg"><img src="assets/author/concurrency.svg" alt="Concurrency"></picture>

**2) Decode speed by scenario**

<picture><source media="(prefers-color-scheme: dark)" srcset="assets/author/dark/decode-by-scenario.svg"><img src="assets/author/decode-by-scenario.svg" alt="Decode by scenario"></picture>

**3) Engine selection**

<picture><source media="(prefers-color-scheme: dark)" srcset="assets/author/dark/engine-decision.svg"><img src="assets/author/engine-decision.svg" alt="Engine selection"></picture>

**4) DFlash-2 speculative decoding on/off**

<picture><source media="(prefers-color-scheme: dark)" srcset="assets/author/dark/mtp-on-off.svg"><img src="assets/author/mtp-on-off.svg" alt="DFlash-2 on off"></picture>

**5) Prefill by prompt length**

<picture><source media="(prefers-color-scheme: dark)" srcset="assets/author/dark/prefill-by-length.svg"><img src="assets/author/prefill-by-length.svg" alt="Prefill by length"></picture>

**6) Public benchmark comparison**

<picture><source media="(prefers-color-scheme: dark)" srcset="assets/author/dark/public-benchmark-comparison.svg"><img src="assets/author/public-benchmark-comparison.svg" alt="Public benchmark comparison"></picture>

**7) Quantization accuracy vs VRAM**

<picture><source media="(prefers-color-scheme: dark)" srcset="assets/author/dark/quant-accuracy-vram.svg"><img src="assets/author/quant-accuracy-vram.svg" alt="Quant accuracy vs VRAM"></picture>

**8) VRAM budget**

<picture><source media="(prefers-color-scheme: dark)" srcset="assets/author/dark/vram-budget.svg"><img src="assets/author/vram-budget.svg" alt="VRAM budget"></picture>

> Model: Muse Glimmer 1.5 (open-sourced 2026-12-18, Apache 2.0)
> Architecture: 29.6B dense (incl. ~1.8B ViT-G/14 perception encoder), 52 layers, GQA 32Q/2KV, 3:1 local/global attention, native 1M+ context, text + image + video input
> This repo indexes public benchmarks across quant tiers, hardware and engines. Full data and sources in [BENCHMARKS.md](assets/BENCHMARKS.md).

## 1. First: 24GB selection

The 24GB card (RTX 4090 / RX 7900 XTX / Arc Pro B60) is an official consumer tier: **weights + 1M KV ~22.1 GiB (INT4 QAT), plus 2.5–3.5 GiB compute/activation buffers**. Meta notes 24 GiB cards run 512K context; reaching 1M requires offloading the vision encoder to CPU ([Meta blog](https://research.meta.ai/blog/muse-glimmer-1-5)).

| Use case | Recommended quant | Resident weights | Measured decode | Accuracy |
| --- | --- | ---: | ---: | --- |
| 32GB main | INT4 QAT + DFlash2 | ~22.1 GiB (incl 1M KV) | 271.8 tok/s @128 (official) | 2.0% avg loss over 16 benchmarks |
| 32GB Blackwell | NVFP4 QAT + DFlash2 | ~21.8 GiB (incl 1M KV) | 258.6 tok/s @128 (official) | 1.3% avg loss |
| 24GB single | INT4 GGUF Q4_K | 15.7 GB weights | 512K context (official tier) | Q4_K is lossless repack of Meta QAT |
| 16GB entry | Unsloth UD-Q4_K_XL | 15.69 GB | 170 tok/s @RTX 5090 | 99.90% QAT weights exact |
| Multi-GPU 1M | Q4_K GGUF, global KV q4_1 | 19,964+17,258 MiB (2x3090) | 260 tool / 215 code tok/s | needle found @80K; quality suite passed |
| Lossless reference | BF16 | 59.6 GB + 5.5 GB drafter | -- (quality ref) | original weights |

Key: the bottleneck is **KV precision** and **DFlash-2 draft acceptance**, not download size. 13 global layers use q4_1 KV, cutting 1M from 13.0 GiB to 4.06 GiB; 39 sliding layers keep only a 2048 window.

### Hardware tier lookup

| VRAM / memory | Usable quant | Reference | Notes |
| --- | --- | --- | --- |
| 16GB+ | UD-Q4_K_XL / Q4_K | 170 (Unsloth 5090) / 15.7 GB weights | official recommends 17GB+ |
| 24GB | INT4 QAT (512K) | RTX 4090 / RX 7900 XTX / Arc Pro B60 | 1M needs vision CPU offload |
| 32GB | INT4 / NVFP4 + DFlash2 | RTX 5090 271.8 / 258.6 (official) | full 1M context |
| Unified 64GB | llama.cpp Q4_K / MLX 4-bit | M5 Pro 18.23 / 14.97 | full 1M KV uses 30.0 / 28.9 GB |
| Multi 2x24GB | vLLM INT4 TP2 / llama.cpp Q4_K | 553 code / 260 tool | 854 aggregate @C16, not mixed with single |
| Server | A100 / MI300X (official) | 218.8 / 160.0 @128 | H100 / PRO 6000 / B300 in official table |

## 2. Quantization fidelity: Unsloth UD v3.1 and official QAT

Protocol: Unsloth measured ~695K tokens / 10 task areas (Wikipedia, chat, code, math, Chinese/Japanese/French, multilingual web, multilingual chat, 32K long context), per-tier Top-1 agreement and KLD, referenced against **BF16 GGUF** ([Unsloth docs](https://unsloth.ai/docs/models/muse-glimmer)).

| Quant | Disk size | Avg Top-1 (higher better) | Avg KLD (lower better) |
| --- | ---: | ---: | ---: |
| UD-IQ2_XXS | 10.74 GB | 88.87% | 0.1085 |
| UD-IQ2_XS | 11.51 GB | 90.41% | 0.0835 |
| UD-IQ2_M | 12.25 GB | 91.03% | 0.0749 |
| UD-Q2_K_XL | 12.44 GB | 91.30% | 0.0711 |
| UD-IQ3_XXS | 13.12 GB | 92.35% | 0.0566 |
| UD-IQ3_M | 13.35 GB | 92.52% | 0.0545 |
| UD-Q3_K_XL | 14.12 GB | 93.35% | 0.0454 |
| UD-IQ4_XS | 15.68 GB | 94.86% | 0.0312 |
| UD-Q5_K_M | 19.19 GB | 96.96% | 0.0142 |
| UD-Q5_K_L | 19.77 GB | 97.14% | 0.0129 |
| UD-Q5_K_XL | 21.78 GB | 97.49% | 0.0105 |
| UD-Q6_K_XL | 26.25 GB | 98.33% | 0.0066 |
| Q8_0 | 29.61 GB | 98.60% | 0.0054 |

Conclusion: **UD-IQ4_XS (15.68 GB / 94.86%) is the 16GB sweet spot on the BF16 curve**; UD-Q5_K_M and above exceed 96% Top-1. **Important caveat**: UD-Q4_K_XL and NVFP4 are Meta QAT weights (a different model from BF16), which Unsloth explicitly keeps off the BF16 curve — compare them against their own exact QAT reference:

| QAT quant | Disk | Weights exact vs QAT checkpoint | mean KLD (llama.cpp) |
| --- | ---: | ---: | ---: |
| Unsloth UD-Q4_K_XL | 15.69 GB | 99.90% | 0.01330 |
| Meta's own INT4 Q4_K | 15.69 GB | 96.59% | 0.01348 |
| Naive re-quant Q4_K | 15.69 GB | 5.97% | 0.08135 |

Official: INT4 loses **2.0%** average accuracy over 16 benchmarks, NVFP4 **1.3%** ([Meta card](https://huggingface.co/meta-models/Muse-Glimmer-1.5-30B)).

### More quant charts

Per-tier fidelity in [Unsloth docs](https://unsloth.ai/docs/models/muse-glimmer); verbatim table in [`assets/community/unsloth/README.md`](assets/community/unsloth/README.md).

## 3. Speed: DFlash-2 and 1M KV

**DFlash-2 speculative decoding** (tonyd2wild, 2x RTX 3090, Q4_K QAT GGUF, draft acceptance by position 75%->8%, 3.8 tokens/step average, single-stream decode tok/s):

| Scenario | Decode tok/s | Draft acceptance |
| --- | ---: | --- |
| Tool call | 259-260 | 57-61% |
| Code | 215-231 | 45-51% |
| Reasoning (high) | 189 | 34-38% |
| Prose | 88 | 12-14% |

Acceptance drops with position (pos1 75% -> pos15 8%); **high-repetition tasks gain a lot, free-form writing hardly at all**. A second 2x3090 llama.cpp recipe reaches 320 tok/s code with 3-stream aggregate, but per-stream drops to 134 — aggregate is not single-stream speed.

**The key to 1M KV** (same recipe): 13 global layers (3, 7, ..., 51) use `q4_1` KV, 39 sliding layers use an f16 ring; 1M global KV drops from 13.0 GiB (f16) to **4.06 GiB**, sliding ring ~0.63 GiB. Launch with `-ctk q4_1 -ctv q4_1 --cache-type-k-swa f16 --cache-type-v-swa f16` ([llama.cpp PR #35154](https://github.com/ggml-org/llama.cpp/pull/35154)).

**M5 Pro three-build comparison** (pratikgx, 64GB unified memory, all full 1M KV, temp 0, reasoning low, 256 gen):

| Build | @512 | @128K | prefill @16K | TTFT @128K | 1M memory |
| --- | ---: | ---: | ---: | ---: | ---: |
| llama.cpp 4-bit Q4_K | **18.23** | 12.80 | 321.96 | 559.61 s | 30.029 GB |
| MLX 4-bit (QAD INT4) | 14.97 | 12.07 | 285.36 | 567.74 s | 28.851 GB |
| ⚠️ MLX 8-bit oQ8e | 9.83 | 8.61 | **398.12** | **393.49 s** | 43.651 GB |

All three score **50/50** on the Fixed Quality Suite v1 (math 20/20, code 10/10, IF 10/10, tool 5/5, 32K needle 5/5) — 8-bit brings no quality gain, only faster prefill and earlier first token.

### Find a route by your hardware (first-hand runs)

> Each row is one same-box same-config route. Numbers are not cross-row comparable, but you can match your hardware and reproduce; full conditions in [BENCHMARKS section 1](assets/BENCHMARKS.md).

| Your hardware | Engine | Quant / precision | Key params & method | Result | Best for |
| --- | --- | --- | --- | --- | --- |
| RTX 5090 32GB | muse-inference | INT4 QAT + DFlash2 | batch=1, 128 tok input | 271.8 tok/s (official) | fastest single GPU |
| RTX 5090 32GB | muse-inference | NVFP4 QAT + DFlash2 | batch=1 | 258.6 tok/s (official) | Blackwell |
| 2x RTX 3090 24GB | vLLM INT4 | fractional_q4 W4A8 + INT8 KV | TP2, DFlash2 15 drafts | 553 code / 854 aggregate | serving |
| 2x RTX 3090 24GB | llama.cpp | Q4_K GGUF + q4_1 KV | 1M unified KV pool, 8 slots | 260 tool / 215 code | GGUF route |
| M5 Pro 64GB | llama.cpp | Q4_K | 1M KV, temp 0 | 18.23 @512 | fastest Mac generation |
| M5 Pro 64GB | MLX | 8-bit oQ8e | 1M KV | 398 prefill @16K | long-doc first token |
| RTX 5090 | Unsloth | UD-Q4_K_XL | 15.69 GB | 170 tok/s | quant quality |

**Tuning rules**: 1) INT4/NVFP4 are QAT weights — never naively re-quantize from BF16 (6x worse KLD); 2) use q4_1 global + f16 sliding KV to fit 1M; 3) engine roles: **vLLM for serving, llama.cpp GGUF for general use, muse-inference as official reference, MLX for Mac**.

## 4. Quant format swap (mix & match)

Muse Glimmer 1.5 ships in 5 official formats ([GETTING_STARTED.md](https://huggingface.co/meta-models/Muse-Glimmer-1.5-30B/blob/main/GETTING_STARTED.md)): **BF16** (59.6 GB + 5.5 GB drafter), **GGUF INT4 Q4_K** (17.4 GB + 1.9 GB mmproj + drafter, recommended for llama.cpp), **NVFP4** (17.4 GB + 1.9 GB, SGLang/vLLM on Blackwell), **INT4 packed** (16.0 GB + 1.8 GB, engine authors / custom converters), **ExecuTorch** (muse-inference). Four DFlash-2 drafter precisions (INT4/NVFP4/Q8_0/BF16) accept 24.1–24.8% and can be mixed freely.

The vision encoder (~1.8B ViT-G/14) is a PTQ mixed-precision package (`Q4_1`/`Q8_0` in GGUF); on 24GB, offload vision to CPU for 1M — multiple 24GB cards fit it directly via q4_1 KV.

## 5. Other formats

- **Unsloth UD v3.1 GGUF**: 13-tier BF16 baseline curve + QAT exact-conversion analysis (UD-Q4_K_XL 99.90% exact), section 2.
- **MLX / oQ8e**: Mac route, 8-bit repack has fastest prefill but slowest generation (pratikgx three builds).
- **muse-inference**: Meta's official engine (PyTorch + ExecuTorch + Helion), `uv pip install muse-inference && muse-inference pull glimmer_1_5 && muse-inference serve`.

## 6. Other quant sources for 24GB

Besides official weights, these sources as of 2026-12-19, by reliability:

| Source | Tier | Size | Feasibility | Notes |
| --- | --- | --- | --- | --- |
| [Meta GGUF official](https://huggingface.co/meta-models/Muse-Glimmer-1.5-30B-GGUF) | INT4 Q4_K + mmproj + drafter | 17.4+1.9 GB | 24GB 512K / 32GB 1M | official llama.cpp route |
| [Unsloth UD](https://unsloth.ai/docs/models/muse-glimmer) | UD-IQ2_XXS -> Q8_0 + UD-Q4_K_XL | 10.74-29.61 GB | 12-32 GB tiers | per-tier fidelity; QAT exact conversion |
| [tonyd2wild vLLM](https://github.com/tonyd2wild/Muse-Glimmer-1.5-30B-vLLM-2x-RTX3090) | fractional INT4 glimmer_q4 | -- | 2x3090 | 553 tok/s code, 27/28 passed |
| [tonyd2wild llama.cpp](https://github.com/tonyd2wild/Muse-Glimmer-1.5-30B-2x-RTX3090) | Q4_K GGUF + q4_1 KV | 19.2 GB full set | 2x3090 1M | needle found @80K |
| [pratikgx dataset](https://huggingface.co/datasets/pratikgx/muse-glimmer-15-30b-m5-pro-mac-mini-bench) | Q4_K / MLX 4-bit / 8-bit | 15.7-33.4 GB | M5 Pro 64GB | three builds 50/50, raw data public |

Conclusion: fastest = RTX 5090 INT4 + DFlash2 (271.8 tok/s @128, official); serving = vLLM INT4 TP2 (553 single / 854 aggregate @C16); quant quality = Unsloth UD-Q4_K_XL (15.69 GB / 99.90% QAT exact / 170 tok/s). License: Apache-2.0, weights and engine commercially usable.

## 7. Launch example (llama.cpp)

Official GGUF + DFlash-2 drafter; llama.cpp needs b10355+ (muse-glimmer architecture) and PR #35153/#35154 (video + hybrid SWA KV):

```bash
# thinking mode (coding / agent recommended)
llama-server \
  -m Muse-Glimmer-1.5-30B-INT4-Q4_K.gguf \
  --mmproj mmproj-Muse-Glimmer-1.5-30B-INT4.gguf --image-max-tokens 4096 \
  --model-draft dflash-Muse-Glimmer-1.5-30B-INT4-Q4_K.gguf \
  --spec-type draft-dflash --spec-draft-n-max 15 -ngld 999 \
  -ngl 999 -fa on -c 65536 \
  --temp 1.0 --top-p 0.95 --top-k 64
```

```bash
# 1M context + 4-bit global KV (multi-GPU 24GB / large RAM)
llama-server \
  -m Muse-Glimmer-1.5-30B-INT4-Q4_K.gguf \
  --model-draft dflash-Muse-Glimmer-1.5-30B-INT4-Q4_K.gguf \
  --spec-type draft-dflash --spec-draft-n-max 15 \
  -ctk q4_1 -ctv q4_1 --cache-type-k-swa f16 --cache-type-v-swa f16 \
  -ngl 999 -fa on -c 1048576 --split-mode layer --temp 1.0 --top-p 0.95 --top-k 64
```

One-click scripts: [`run-24gb.sh`](assets/run-24gb.sh) / [`run-24gb.ps1`](assets/run-24gb.ps1), env vars override. Log new runs in [`benchmarks-README.md`](assets/benchmarks-README.md).

Pitfalls: add `q4_1-q4_1` to `-DGGML_CUDA_FA_QUANTS` for CUDA; video input needs `ffmpeg`/`ffprobe` on PATH. `reasoning_effort` accepts only `low/medium/high/xhigh` (case-sensitive, `"LOW"` returns 500), default xhigh; leave `max_tokens` budget for reasoning. Never naively re-quantize QAT weights to smaller groups — ~3% PPL regression. On a single 24GB card, 1M needs vision offload to CPU; only 512K fits fully on card.

## 8. FAQ

**Q: INT4 or NVFP4?** A: Blackwell (RTX 50 series) -> NVFP4 (native Tensor Cores, 1.3% avg loss); Apple / pre-Blackwell NVIDIA / AMD / Intel / CPU -> INT4 (INT8 acceleration, 2.0% loss). Weights + 1M KV are ~21.8 / 22.1 GiB respectively.

**Q: Why is DFlash-2 sometimes fast, sometimes useless?** A: Draft acceptance decides — code/tool 50-60% acceptance yields 215-260 tok/s, free prose only 12-14% (88 -> ~100). On M5 Pro random-word prompts only 10-21% accepted, but a real vision-check answer at 56/75 accepted hits 71.85 tok/s.

**Q: UD-Q4_K_XL and UD-IQ4_XS are both 4-bit — why separate?** A: UD-IQ4_XS is quantized from BF16 and referenced to the BF16 curve (94.86% Top-1); UD-Q4_K_XL is converted from Meta's QAT checkpoint and referenced to that checkpoint (99.90% weights exact) — two different models, Unsloth explicitly keeps them off one curve.

**Q: llama.cpp / MLX / 8-bit on M5 Pro?** A: generation speed -> llama.cpp Q4_K (18.23); long-doc first token -> MLX 8-bit (TTFT 393 s vs 568 s for 4-bit); all three score 50/50 quality.

**Q: Commercial use?** A: Apache-2.0; weights and muse-inference engine are commercially usable.

## 9. Changelog

- 2026-12-19: initial version. 65 runs / 5 engines, every run traced to Meta official blog/card/GETTING_STARTED, Unsloth docs, pratikgx first-hand dataset, and tonyd2wild's two GitHub recipes.
- 2026-12-19: structure aligned with sister repos `qwen4-35b-a3b-benchmarks` and `mistral-5-nano-nemochonk-95b-benchmarks` — 10-section README, 8 author charts (light/dark), 4 community archives, launch scripts, log template, bilingual handoff/project summary; panorama/hardware-map/speed/decision complete.
- 2026-12-19: panorama uses Unsloth UD 13-tier Top-1 curve + Meta official 5-model same-protocol index recomputation; QAT weights (INT4/NVFP4) marked with ⚠ diamonds, never mixed with the BF16 curve.

## 10. Sources

- Project docs: [Project summary](assets/PROJECT_SUMMARY.en.md) · [AI handoff](assets/HANDOFF.en.md)
- [Meta official model card](https://huggingface.co/meta-models/Muse-Glimmer-1.5-30B) (architecture, benchmark table, AA index, quant schemes, artifacts)
- [Meta official blog](https://research.meta.ai/blog/muse-glimmer-1-5) (5 devices x 6 lengths prefill/decode table, quant comparison, hardware tiers)
- [GETTING_STARTED.md](https://huggingface.co/meta-models/Muse-Glimmer-1.5-30B/blob/main/GETTING_STARTED.md) (8 repos, engine commands, sampling params)
- [Unsloth docs](https://unsloth.ai/docs/models/muse-glimmer) (UD v3.1 13-tier Top-1/KLD, INT4 QAT analysis, drafter precisions)
- [pratikgx first-hand dataset](https://huggingface.co/datasets/pratikgx/muse-glimmer-15-30b-m5-pro-mac-mini-bench) (M5 Pro three-build raw data)
- [tonyd2wild vLLM recipe](https://github.com/tonyd2wild/Muse-Glimmer-1.5-30B-vLLM-2x-RTX3090) · [llama.cpp recipe](https://github.com/tonyd2wild/Muse-Glimmer-1.5-30B-2x-RTX3090)
- Community archives with verbatim tables and caveats: `assets/community/meta-official/` · `assets/community/unsloth/` · `assets/community/pratikgx-apple/` · `assets/community/tonyd2wild-3090/`

- 2026-12-19: first image switched to the shared "unified local-quant baseline" (X=GGUF size, Y=AA score normalized x per-tier Top-1 estimated score, six models on one ruler); added 19 GitHub community first-hand runs (RTX 4090/3090/5090M/V100, DGX Spark single/dual, M2 Pro/M1 mini/M5 Ultra, RDNA3/Strix Halo), matrix 13->32 runs.
- 2026-12-19 (late): second sweep added 18 first-hand runs (Intel Arc + Ascend NPU first-time coverage); unified first image synced; top section streamlined. Matrix 32->50 runs.
- 2026-12-20: third `pushed:>=12-19` sweep added 15 first-hand runs - **first-time Google TPU v6e-1 coverage**, plus Intel Arc B70 SYCL, CMP 170HX, AMD 8060S/Strix Halo, Windows glimmer-turbo, Mac oMLX/Pulsar, DGX Spark multi-session, 2x3090 NVFP4; repo About (description/topics/homepage) fully rewritten for Muse Glimmer 1.5 with search keywords. Matrix 50->65 runs.
- 2026-12-19 (late): second multi-keyword sweep of GitHub repos/issues/PRs + Hugging Face, adding 18 first-hand runs — **first-time coverage of Intel Arc (B65/B70) and Ascend 950 NPU platforms**, plus RTX PRO 6000/5000, RTX 5090 NVFP4 at full 1M, single V100 16GB full-VRAM, 2x/4x 3090 Full BF16, M5 Ultra Helion; first image synced to sister repos' latest method (geometric mean of 6 AA sub-scores); top section streamlined into a "one image, one caption" three-step selection flow, dropping the redundant selection panorama. Matrix 32->65 runs.
- 2026-12-20: Added interactive first chart `assets/unified/local-quant/interactive.html` (one shared engine, per-repo embedded data) - view 1 six-model comparison, click this repo's model to reach view 2 per-tier per-provider fidelity with provider/bit/size/fidelity filters and a sortable pick table; cross-provider compares relative-to-full retention only. Homepage first-chart prose trimmed again; static image kept as offline fallback.

> Data checked 2026-12-19. Engines and quants move fast; refer to linked sources. ⚠️ Peaks (short prompt + speculative decoding) are not sustained decode; aggregate throughput (multi-concurrency) is never mixed with single-stream; fidelity references differ by provider (BF16 vs QAT checkpoint) and are never cross-compared.
