# Muse Glimmer 1.5 30B Benchmark Matrix: Quantization x Hardware x Engine

简体中文 · [English](BENCHMARKS.en.md) · back to [README](../README.md)

> Method: every number comes from Meta official model card/blog, Unsloth docs, pratikgx first-hand dataset, or tonyd2wild's two GitHub recipes — recorded verbatim, **never cross-source mixed**. Higher tok/s is better; quality columns keep the original accuracy / KLD / Top-1 metric.
> Sources differ in prompt length, KV precision, reasoning level and batch size — check the "conditions" column.
> Filter all 13 runs by tier / engine / quant -> [interactive hardware guide](hardware-guide.html); static map -> [hardware lookup map](decision/hardware-map.png).

> Each run carries three tags: **L1 hardware/VRAM x L2 quantization x L3 engine/driver**. Static overview below; filter by any combination -> [offline matrix](matrix3d.html).

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="matrix3d/overview-dark.png">
  <source media="(prefers-color-scheme: light)" srcset="matrix3d/overview.png">
  <img src="matrix3d/overview.png" alt="Three-layer taxonomy overview">
</picture>

## 0. First-hand data: Meta official / Unsloth / pratikgx / tonyd2wild

> Sources: [Meta card](https://huggingface.co/meta-models/Muse-Glimmer-1.5-30B) & [blog](https://research.meta.ai/blog/muse-glimmer-1-5), [Unsloth docs](https://unsloth.ai/docs/models/muse-glimmer), [pratikgx M5 Pro dataset](https://huggingface.co/datasets/pratikgx/muse-glimmer-15-30b-m5-pro-mac-mini-bench), [tonyd2wild vLLM](https://github.com/tonyd2wild/Muse-Glimmer-1.5-30B-vLLM-2x-RTX3090) & [llama.cpp](https://github.com/tonyd2wild/Muse-Glimmer-1.5-30B-2x-RTX3090).

**Meta official throughput (batch=1, decode uses DFlash-2; input 128/512/2K/8K/32K/128K)**

| Device | Decode tok/s (128->128K) | Prefill tok/s (128->128K) | Notes |
|---|---|---|---|
| RTX 5090 NVFP4 | 258.6 / 258.5 / 254.5 / 245.6 / 226.7 / 162.1 | 4.0K / 10.4K / 12.9K / 11.6K / 10.0K / 6.8K | 16 tokens verified/step |
| RTX 5090 INT4 | 271.8 / 257.5 / 246.7 / 251.6 / 230.3 / 182.7 | 5.4K / 8.5K / 9.7K / 8.8K / 7.8K / 5.4K | official single-request peak |
| A100 | 218.8 / 216.7 / 212.3 / 202.1 / 175.3 / 114.9 | 3.2K / 5.1K / 5.4K / 5.2K / 4.7K / 3.4K | datacenter reference |
| AMD MI300X | 160.0 / 159.8 / 144.3 / 134.7 / 117.8 / 81.1 | 2.3K / 2.9K / 3.1K / 2.9K / 2.3K / 1.1K | AMD desktop proxy |
| Apple M5 Max | 55.6 / 54.8 / 50.0 / 50.0 / 49.8 / 45.8 | 1.4K / 1.5K / 1.4K / 1.3K / 1.2K / 812 | 8 tokens/step (1 anchor + 7 drafted) |

Quantization: INT4 weights + 1M KV ~22.1 GiB / 2.0% avg loss; NVFP4 ~21.8 GiB / 1.3% (plus 2.5-3.5 GiB buffers). 24 GiB cards run 512K; 1M needs vision offload to CPU.

**tonyd2wild 2x RTX 3090 llama.cpp (Q4_K QAT GGUF + DFlash2, 1M unified KV pool, 8 slots)**

| Scenario | 1-stream tok/s | Draft acceptance |
|---|---:|---|
| Tool call | 259 / 260 | 57-61% |
| Code | 231 / 215 | 45-51% |
| Reasoning (high) | 189 / 189 | 34-38% |
| Prose | 88 / 88 | 12-14% |

3-stream aggregate code 320 tok/s (134 per stream); acceptance by position pos1 75% -> pos15 8%, 3.8 tokens/step average. Prefill 16K 1,652 / 46K 1,689 tok/s; VRAM 19,964 + 17,258 MiB; global KV q4_1 4.06 GiB@1M (f16 13.0 GiB); needle found @80K.

**pratikgx M5 Pro Mac mini 64GB three builds (all full 1M KV, temp 0, reasoning low, 256 gen)**

| Build | @512 | @128K | prefill @16K | TTFT @128K | 1M memory | Quality suite |
|---|---:|---:|---:|---:|---:|---|
| llama.cpp 4-bit Q4_K | 18.23 | 12.80 | 321.96 | 559.61 s | 30.029 GB | 50/50 |
| MLX 4-bit (QAD INT4) | 14.97 | 12.07 | 285.36 | 567.74 s | 28.851 GB | 50/50 |
| ⚠️ MLX 8-bit oQ8e | 9.83 | 8.61 | 398.12 | 393.49 s | 43.651 GB | 50/50 |

Fixed Quality Suite v1: math 20/20, code 10/10, IF 10/10, tool 5/5, 32K needle 5/5. KV cache 494 MiB@32K / 13,390 MiB@1M (same across builds).

## 1. Matrix overview (13 runs)

| # | Hardware | Engine | Quant | Context | Decode tok/s | Prefill | Quality / notes | Memory | Three-layer tags | Source |
|---|---|---|---|---|---|---|---|---|---|---|
| 1 | RTX 5090 32GB（NVFP4，官方） | Meta muse-inference（blog 官方表） | NVFP4 QAT（Blackwell 原生） | 128/512/2K/8K/32K/128K | 258.6 / 258.5 / 254.5 / 245.6 / 226.7 / 162.1 tok/s | 4.0K / 10.4K / 12.9K / 11.6K / 10.0K / 6.8K tok/s | DFlash2 投机解码；batch=1；16 token/step | 权重+1M KV ≈21.8 GiB（另需 2.5–3.5 GiB 缓冲） | L1:32GB·NVIDIA / L2:NVFP4·4-bit / L3:muse-inference | [Meta 官方博客 · Inference Thro](https://research.meta.ai/blog/muse-glimmer-1-5) |
| 2 | RTX 5090 32GB（INT4，官方） | Meta muse-inference（blog 官方表） | INT4 QAT（INT4w/INT8a） | 128/512/2K/8K/32K/128K | 271.8 / 257.5 / 246.7 / 251.6 / 230.3 / 182.7 tok/s | 5.4K / 8.5K / 9.7K / 8.8K / 7.8K / 5.4K tok/s | 128K 输入时仍有 182.7 tok/s；官方单请求峰值 | 权重+1M KV ≈22.1 GiB（另需 2.5–3.5 GiB 缓冲） | L1:32GB·NVIDIA / L2:INT4-QAT·4-bit / L3:muse-inference | [Meta 官方博客 · Inference Thro](https://research.meta.ai/blog/muse-glimmer-1-5) |
| 3 | NVIDIA A100（官方） | Meta muse-inference（blog 官方表） | INT4/NVFP4 QAT | 128/512/2K/8K/32K/128K | 218.8 / 216.7 / 212.3 / 202.1 / 175.3 / 114.9 tok/s | 3.2K / 5.1K / 5.4K / 5.2K / 4.7K / 3.4K tok/s | 数据中心参考 | — | L1:服务器·服务器卡 / L2:INT4-QAT·4-bit / L3:muse-inference | [Meta 官方博客](https://research.meta.ai/blog/muse-glimmer-1-5) |
| 4 | AMD MI300X（官方，AMD 桌面代理） | Meta muse-inference（blog 官方表） | INT4/NVFP4 QAT | 128/512/2K/8K/32K/128K | 160.0 / 159.8 / 144.3 / 134.7 / 117.8 / 81.1 tok/s | 2.3K / 2.9K / 3.1K / 2.9K / 2.3K / 1.1K tok/s | 官方注明 MI300X 作为 AMD 桌面 GPU 代理 | — | L1:服务器·AMD / L2:INT4-QAT·4-bit / L3:muse-inference | [Meta 官方博客](https://research.meta.ai/blog/muse-glimmer-1-5) |
| 5 | Apple M5 Max（官方） | Meta muse-inference / ExecuTorch（blog 官方表） | INT4 QAT（Apple Neural Accelerator） | 128/512/2K/8K/32K/128K | 55.6 / 54.8 / 50.0 / 50.0 / 49.8 / 45.8 tok/s | 1.4K / 1.5K / 1.4K / 1.3K / 1.2K / 812 tok/s | M5 Max 每步验证 8 token（1 anchor + 7 drafted），其他设备 16 | 统一内存 32GB 档 | L1:统一内存·Apple / L2:INT4-QAT·4-bit / L3:muse-inference | [Meta 官方博客](https://research.meta.ai/blog/muse-glimmer-1-5) |
| 6 | Apple M5 Pro Mac mini 64GB（307 GB/s，macOS 27.2.1） | llama.cpp 4-bit（作者实测，temp 0，reasoning low，256 gen） | llama.cpp 4-bit INT4 Q4_K（Meta QAT GGUF） | 512 / 128K，KV 满 1,048,576 | 18.23 tok/s@512 / 12.80 tok/s@128K；DFlash2 视觉核查 71.85（56/75 draft 接受） | 321.96 tok/s@16K / 234.64@128K；TTFT 559.61 s@128K | Fixed Quality Suite v1 50/50（math 20/20、code 10/10、IF 10/10、tool 5/5、32K 针 5/5） | 30.029 GB RSS@1M；KV 13,390 MiB@1M（494 MiB@32K） | L1:统一内存·Apple / L2:Q4_K·4-bit / L3:llama.cpp | [pratikgx 一手数据集（2026-12-18 ](https://huggingface.co/datasets/pratikgx/muse-glimmer-15-30b-m5-pro-mac-mini-bench) |
| 7 | Apple M5 Pro Mac mini 64GB（MLX 4-bit） | MLX 4-bit（同作者三构建横评） | MLX 4-bit（Meta QAD INT4） | 512 / 128K，KV 满 1M | 14.97 tok/s@512 / 12.07 tok/s@128K | 285.36 tok/s@16K / 231.07@128K；TTFT 567.74 s | Fixed Quality Suite v1 50/50（与 llama.cpp/8-bit 同为满分） | 28.851 GB MLX active@1M；磁盘 16.506 GB | L1:统一内存·Apple / L2:INT4-QAT·4-bit / L3:MLX | [pratikgx 一手数据集](https://huggingface.co/datasets/pratikgx/muse-glimmer-15-30b-m5-pro-mac-mini-bench) |
| 8 | Apple M5 Pro Mac mini 64GB（MLX 8-bit） | MLX 8-bit（同作者三构建横评） | MLX 8-bit oQ8e（~8.98 bpw，社区重打包） | 512 / 128K，KV 满 1M | 9.83 tok/s@512 / 8.61 tok/s@128K（预热更慢，但 prefill 最快） | 398.12 tok/s@16K / 333.39@128K；TTFT 393.49 s（比 4-bit 早 174 s 出首 token） | Fixed Quality Suite v1 50/50；8-bit 未带来质量提升 | 43.651 GB MLX active@1M；磁盘 33.441 GB | ⚠️derivative · L1:统一内存·Apple / L2:oQ8e·8-bit / L3:MLX | [pratikgx 一手数据集](https://huggingface.co/datasets/pratikgx/muse-glimmer-15-30b-m5-pro-mac-mini-bench) |
| 9 | 2× RTX 3090 24GB（NVLink，240W，TP2） | vLLM PR #75696 + glimmer_q4 插件 + Triton attn | Meta fractional INT4（glimmer_q4 W4A8 Triton） | 262,144/请求；KV 池 1,683,882 token | code 553 tok/s@C1 / 854@C16；tool 524；prose 129@C1 / 281@C16 | 8K 2,461 / 32K 2,163 / 100K 1,568 / 200K 1,060 tok/s；TTFT 0.12 s（短） | 提示套件 27/28 通过；8K–200K 针 6/6 命中；草稿接受 code 66% 中位 | 每卡最高 22.6 / 23.6 GiB | L1:多卡·NVIDIA / L2:INT4-QAT·4-bit / L3:vLLM | [tonyd2wild GitHub 一手（2026-](https://github.com/tonyd2wild/Muse-Glimmer-1.5-30B-vLLM-2x-RTX3090) |
| 10 | 2× RTX 3090 24GB（NVLink，TP2，prefill 档） | vLLM PR #75696 + glimmer_q4，TIER=prefill | Meta fractional INT4 + BF16 KV（FlashAttention） | 262,144；KV 池 1,032,204 token | code 387 tok/s@C1 / 844@C16（另一路其他流量干扰） | 100K 首 token 48.1 s（2,146 tok/s）；8K 2,690 / 32K 2,556 tok/s | 针 4/4（8K–100K）；长文档单任务最快档 | 每卡 ~22.6 GiB | L1:多卡·NVIDIA / L2:INT4-QAT·4-bit / L3:vLLM | [tonyd2wild GitHub 一手（prefi](https://github.com/tonyd2wild/Muse-Glimmer-1.5-30B-vLLM-2x-RTX3090) |
| 11 | 2× RTX 3090 24GB（NVLink，layer split） | llama.cpp master a4e65a86 + PR #35153/#35154 | Meta INT4 QAT Q4_K GGUF（无损重打包，19.2 GB 全套） | 1,048,576 KV 池 / 8 slot；单请求 262,144 | tool 259/260 · code 231/215 · reasoning 189 · prose 88 tok/s；3 流聚合 code 320 | 16K 1,652 / 46K 1,689 tok/s；TTFT 10 s@16K | 80K 针命中；视觉 OCR→JSON/形状计数/多图、并行/嵌套工具调用通过 | 19,964 + 17,258 MiB；global KV q4_1 仅 4.06 GiB@1M（f16 为 13.0 GiB） | L1:多卡·NVIDIA / L2:Q4_K·4-bit / L3:llama.cpp | [tonyd2wild llama.cpp 仓一手（2](https://github.com/tonyd2wild/Muse-Glimmer-1.5-30B-2x-RTX3090) |
| 12 | RTX 5090 32GB（Unsloth Desktop） | Unsloth Desktop / llama.cpp | UD-Q4_K_XL（15.69 GB，从 Meta INT4 QAT 直转，99.90% 权重精确） | — | 170 tok/s（Unsloth 官方） | — | vs QAT 参考：mean KLD 0.01330（Meta 自带 GGUF 0.01348）；top-1 99.31% | 17 GB+ 显存/内存；1M KV 全注意力层估计 13 GiB | L1:32GB·NVIDIA / L2:UD-Q·4-bit / L3:llama.cpp | [Unsloth 官方文档（2026-12-19 更新](https://unsloth.ai/docs/models/muse-glimmer) |
| 13 | 官方基准（AA Intelligence Index v5.0.2） | Meta 官方评测（xhigh 推理强度） | BF16 原权重 | — | —（质量分） | — | AA 智能指数 34；DeepSWE v1.1 74.1；Terminal-Bench 4.1 34.9；AutomationBench 65.0；每任务输出 66.2K token | BF16 59.6 GB + 草稿 5.5 GB | L1:服务器·服务器卡 / L2:BF16·FP / L3:vLLM·SGLang | [Meta 官方模型卡](https://huggingface.co/meta-models/Muse-Glimmer-1.5-30B) |

## 2. Quantization quality baseline

Meta official model card (5-model same-protocol table): AA Intelligence Index v5.0.2 — Muse Glimmer 1.5 **34** / Qwen4-35B-A3B 25 / Qwen3.8-27B 20 / Inkling 2 Mini 20 / Muse Glimmer 1.0 6. DeepSWE v1.1 74.1 (1.0: 4.4); Terminal-Bench 4.1 34.9 (1.0: 0.5); AutomationBench 65.0; 66.2K output tokens/task (Qwen4-35B: 205.1K). ⚠️ Directional cross-benchmark estimate, not local throughput.

### Unsloth UD v3.1 per-tier fidelity (vs BF16 GGUF, 695K tokens / 10 domains)

| Quant | Disk | Avg Top-1 | Avg KLD |
|---|---:|---:|---:|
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

⚠️ Reference is BF16 GGUF. **UD-Q4_K_XL / NVFP4 are Meta QAT weights (a different model), explicitly kept off the BF16 curve by Unsloth** — compared against their own exact QAT reference: Unsloth UD-Q4_K_XL 99.90% exact / mean KLD 0.01330; Meta's own Q4_K 96.59% / 0.01348; naive re-quant 5.97% / 0.08135. Source: [Unsloth docs](https://unsloth.ai/docs/models/muse-glimmer).

### Panorama peer position (recomputed)

10 same-protocol benchmarks (AA-Briefcase / AutomationBench / GDP.pdf / FrontierCode / Terminal-Bench 4.1 / ALE / DeepSearchQA / GAIA / HLE / VideoMME) normalized to best=100 per benchmark then geometric mean: Muse 1.5 100.0 / Qwen4-35B 74.5 / Qwen3.8-27B 63.6 / Inkling2Mini 60.8 / Muse 1.0 24.1. ⚠️ Different ruler from official AA v5.0.2 index (34/25/20/20/6), never mixed; only Muse has a UD curve, other models get full-precision baseline points (no public same-protocol per-tier fidelity).

## 3. By engine

- **muse-inference** (Meta official): PyTorch + ExecuTorch + Helion; official 5-device table; RTX 5090 INT4 271.8 / NVFP4 258.6 / M5 Max 55.6 tok/s.
- **vLLM** (community TP2 recipe): Meta fractional INT4 glimmer_q4 W4A8 + INT8 KV + DFlash2, code 553 single / 854 aggregate @C16; 27/28 prompts passed.
- **llama.cpp** (official GGUF + community recipe): Q4_K lossless repack of Meta QAT, 1M unified KV pool + q4_1 global KV; tool 260 / code 215 tok/s.
- **MLX / Unsloth**: M5 Pro three builds 18.23 / 14.97 / 9.83; Unsloth UD-Q4_K_XL RTX 5090 170 tok/s + per-tier fidelity.

## 4. Contribution template

See [`benchmarks-README.md`](benchmarks-README.md): append one row per same-box same-config run, record hardware/VRAM/RAM/driver/engine build/quant/context/DFlash2/memory peak/prefill/decode/command; aggregate and single-stream separated; ⚠️ derivatives listed separately.

## 5. Sources

- [Meta model card](https://huggingface.co/meta-models/Muse-Glimmer-1.5-30B) · [Meta blog](https://research.meta.ai/blog/muse-glimmer-1-5) · [GETTING_STARTED.md](https://huggingface.co/meta-models/Muse-Glimmer-1.5-30B/blob/main/GETTING_STARTED.md)
- [Unsloth docs](https://unsloth.ai/docs/models/muse-glimmer) · [pratikgx dataset](https://huggingface.co/datasets/pratikgx/muse-glimmer-15-30b-m5-pro-mac-mini-bench)
- [tonyd2wild vLLM](https://github.com/tonyd2wild/Muse-Glimmer-1.5-30B-vLLM-2x-RTX3090) · [tonyd2wild llama.cpp](https://github.com/tonyd2wild/Muse-Glimmer-1.5-30B-2x-RTX3090)
- Verbatim tables and caveats: `community/meta-official/` · `community/unsloth/` · `community/pratikgx-apple/` · `community/tonyd2wild-3090/`

> Data checked 2026-12-19. ⚠️ Peaks (short prompt + speculative decoding) are not sustained decode; aggregate never mixed with single-stream; fidelity with different references never cross-compared.
