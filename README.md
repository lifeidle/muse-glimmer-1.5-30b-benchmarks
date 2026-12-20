# Muse Glimmer 1.5 30B Benchmark Matrix: Quantization x Hardware x Engine

![License: Apache-2.0](https://img.shields.io/badge/License-Apache--2.0-blue?style=flat-square) ![Stars](https://img.shields.io/github/stars/lifeidle/muse-glimmer-1.5-30b-benchmarks?style=flat-square) ![Last commit](https://img.shields.io/github/last-commit/lifeidle/muse-glimmer-1.5-30b-benchmarks?style=flat-square) ![65 data rows](https://img.shields.io/badge/65-data%20rows-blue?style=flat-square) ![5 engines](https://img.shields.io/badge/5-engines-purple?style=flat-square) ![9 charts](https://img.shields.io/badge/9-charts-orange?style=flat-square) ![7 quant families](https://img.shields.io/badge/7-quant%20families-green?style=flat-square)

English · [简体中文](README.zh.md)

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

| Tier | Preferred route | Representative decode (single-stream) | Key limit |
| --- | --- | --- | --- |
| **16GB** | RTX 5060/5070 Ti 16GB NVFP4 / V100 16GB VTQ | 54.9 (5060Ti) / 227 structured (5070Ti) / 331 DFlash (V100) | weights 15.7GB+; 1M KV needs offload or INT8 |
| **24GB** | RTX 4090/3090 llama.cpp Q4_K + DFlash2 | 190-222 (4090) / 307 HumanEval (3090) | weights + 1M KV ~22.1 GiB; 1M needs vision offload |
| **32GB** | RTX 5090 NVFP4 full-1M (vLLM) / INT4 (official) | **341-376 reasoning** (NVFP4 1M) / 271.8 @128 (INT4) | NVFP4 Blackwell-only; full 1M needs 32GB |
| **48GB+** | RTX PRO 6000 / 2x3090 / Strix Halo | 171.9 (PRO6000) / 345 (2x3090 code) / 155 (Strix Halo lists) | multi-GPU is TP2/layer-split; aggregate never mixed |
| **Unified (Mac)** | M5 Ultra Helion / M5 Max / M5 Pro llama.cpp | 67.2 @32K (M5 Ultra) / 55.6 (M5 Max) / 18.23 (M5 Pro) | M5 Pro full 1M KV uses 30 GB RSS |
| **New platforms** | Intel Arc B70 / Ascend 950 NPU / Google TPU v6e-1 | 98 DFlash (Arc B70) / 258.8 (NPU) / 64.7 (TPU) | all community first-hand; different engines, direction only |
| **Server reference** | A100 / MI300X (official) | 218.8 / 160.0 tok/s @128 | MI300X is AMD desktop proxy; AA index 34 |

**Full detail (all 65 runs, grouped by tier, descending by representative speed within tier)**

> Every row links to its source; ⚠ marks derivative weights or kernel-opt A/B comparisons; aggregate throughput is noted in "Quality / conditions" and never counted as single-stream. Click a source for the full config.

#### 16GB (4 runs)

| Hardware | Engine | Quant | Context | Decode tok/s | Prefill | Quality / conditions | Memory | Tags | Source |
|---|---|---|---|---|---|---|---|---|---|
| AMD Radeon 8060S gfx1151（ROG Flow Z13，93W） | gufo + W4A4 prefill patches（Windows 11） | W4A4 / Q4_K | 2K–3.25K prefill | code 77.8 / math 72.9（W4A4）；128K 多轮 67.5 vs 12.6 | 680 @2K / 652 @3.25K（+16–28%） | 11/11 SHA-256 精确 vs 无 drafter；9/9 tool calls；math_nll 0.0998 | — | L1:16GB·AMD / L2:Q4_K·4-bit / L3:llama.cpp | [olishoc](https://github.com/olishoc/Muse-Glimmer-1.5-8060s-Optimisation) |
| RTX 5070 Ti 16GB（sm_120，300W） | Basalt + Logit-Lens steering | NVFP4 QAT（官方 ckpt） | 16K | 63 conv / 227 structured（接受 97.1%）/ 45 prose | 6,605 @16K | 0% 4-bit requantization drift；rank-1 方向审计 | 15.42 GiB 可用（权重 16.33 GiB 需 offload） | L1:16GB·NVIDIA / L2:NVFP4·4-bit / L3:vLLM | [HemangKumawat](https://github.com/HemangKumawat/glimmer-lens) |
| RTX 5060 Ti 16GB（1×，50/52 层在卡） | TheInfamousJrod tuned（冷 embedding offload） | NVFP4 / INT4 QAT | 131K（NVFP4 GGUF） | 54.9 R1 / 44.3 C1（50 层）；全 52 层 32.3 | 1,427 | 88.5 W；62.0 tok/s/100W | — | L1:16GB·NVIDIA / L2:NVFP4·4-bit / L3:llama.cpp | [TheInfamousJrod](https://github.com/TheInfamousJrod/muse-glimmer-1.5-30b-sm86-sm120-tuning) |
| Tesla V100-SXM2 16GB（1×，sm_70） | VoltaXceed-Dense v0.1.0（原生 CUDA） | VTQ_T4 4.125bpw / FITQ-128 3.73bpw | 32K（INT8 KV） | 纯 AR 34.79–38.01；DFlash structured 331.11 / code 233.86 / prose 113.17 | 1,470.8 @4K / 1,175.6 @32K | 100% 显存内、0% offload；≤58°C 主动冷却 best-of-3；韩/英双语测 | 14.87 / 15.51 GiB（<16GB） | L1:16GB·NVIDIA / L2:fractional_q4·3-bit / L3:vLLM | [wjsghk7664 VoltaXceed-Dens…](https://github.com/wjsghk7664/VoltaXceed-Dense) |

#### 24GB (11 runs)

| Hardware | Engine | Quant | Context | Decode tok/s | Prefill | Quality / conditions | Memory | Tags | Source |
|---|---|---|---|---|---|---|---|---|---|
| RTX 3090 24GB（300W） | llama-server（fused MLP kernels，512K Full Patch） | EXL3 4.0 bpw（Meta INT4 目标 + 校准 DFlash-2 + 6-bit 视觉卸载） | 512K（18.7 GiB）/ 1M（20.4 GiB） | code 307 tok/s HumanEval / 286 GSM8K；prose 102–126（266 sustained）；1M 下 17.8 @908K | 2,626 @56K / 1,148 @352K；1M 档 2,953 @32K / 970 @500K | ⚠ HumanEval 39/40、GSM8K 40/40；1M 下 3/3 针 @500K & 908K | 18.7 GiB 峰值（512K，~4.8 free）/ 20.4 GiB（1M） | L1:24GB·NVIDIA / L2:UD-Q·4-bit / L3:llama.cpp | [danbunnell](https://github.com/danbunnell/muse-glimmer-1.5-rtx3090) |
| RTX 3090 24GB（13700K） | glimmer-turbo patched llama.cpp（compact INT4 kernels） | Meta INT4 QAT + q8_0 KV（紧凑 INT4 kernels + lossless draft trees） | 262,144（q8_0 KV；524,288 亦可 fit） | 长上下文 C++ 41 → 156 → 272 tok/s（stock → 一档 → turbo）；agent 会话 1.7–2.1× | — | ⚠ 同输出（lossless draft trees）；server VRAM 17,882 MiB vs stock 19,150 | 17.882 GiB（turbo） | L1:24GB·NVIDIA / L2:INT4-QAT·4-bit / L3:llama.cpp | [NevermindNilas](https://github.com/NevermindNilas/glimmer-turbo) |
| RTX 4090 24GB（400W，~2.4GB 桌面占用） | llama.cpp CUDA sm_89（fused Q4_1 MMA FlashAttention + PR #35154 + AVX2 Top-K） | Meta QAD INT4 Q4_K GGUF（~18.0 GiB 含视觉） | 655,360 tokens 统一 KV 池，1–4 并发 | 单流 code 190–222 tok/s；100K 后续 146.6；400K 后续 78–118；4 流聚合 486–534（133–140/流） | 4×50K 并发首槽 2,740 tok/s | DFlash2 开启；长上下文针召回已验证；vs stock +10–13% 4 流 / +38% 长上下文 | 22,396 MiB @524K（比 stock −530 MiB） | L1:24GB·NVIDIA / L2:INT4-QAT·4-bit / L3:llama.cpp | [lucataco](https://github.com/lucataco/Muse-Glimmer-1.5-RTX-4090) |
| Windows 11（glimmer-turbo-win，RTX 3090） | ApatheticMioz glimmer-turbo Windows 原生构建 | Q4_K + DFlash-2 | 32K / 126K / 513K | code 198–199（low）/ 140–150（high）；math 190–214；prose 122–139 | 1,240 @32K / 962 @126K / 587 @513K | 冷针 512,997-token 提示仍 73.2 tok/s；secret 在 reasoning 中复现 | — | L1:24GB·NVIDIA / L2:Q4_K·4-bit / L3:llama.cpp | [ApatheticMioz](https://github.com/ApatheticMioz/glimmer-turbo-win) |
| RTX 5090 Laptop 24GB（GB20? 移动卡，240W） | vLLM v2（PR #75696 + 指数/块 DFlash-2 + SM120 fusions） | Meta NVFP4 QAT + DFlash-2（BLNHC BF16 SWA + NVFP4 全局） | 512K Vision / 1M Text-Only（1,083K KV pool） | reasoning 189.7（peak 194.3）tok/s；code 173.5；greedy 198.5；4 流 482.8（134.8/流） | 4,363 tok/s（短）/ 2,054 @202K；TTFT 86–90 ms | 502K 针 PASS；无 DFlash2 基线仅 41.3 tok/s；llama.cpp 备选 150.1 code / 768K | 512K 档 ~21.9 GB；1M 档 24 GB 内 | L1:24GB·NVIDIA / L2:NVFP4·4-bit / L3:vLLM | [batschu](https://github.com/batschu/Muse-Glimmer-1.5-30B-RTX5090M-vLLM) |
| 1–2× RTX 3090 24GB（llama.cpp Q4_K） | lulakien 1M KV probe + DFlash-2 | Q4_K | 1M | code 144–269（greedy）；1M 深度 decode 196（accept 5.1） | ~1,030 @1M（冷 971s） | needle 3/3；4 agent 短流 477–540 aggregate（非单流） | — | L1:24GB·NVIDIA / L2:Q4_K·4-bit / L3:llama.cpp | [lulakien](https://github.com/lulakien/muse-glimmer-1.5-30b-rtx3090) |
| RTX 3090 24GB（300W） | vLLM 128K Auto launcher | Meta INT4 权重 + vLLM + DFlash-2 | 128K（129,434-token 实测） | 长日志场景生成 ~131.5 tok/s；129K prompt 首 token 94.55 s，缓存后 0.39 s | 129,434 token prompt 94.55 s → 首 token | 含 benchmark 客户端与 2026-12-19 实测 | — | L1:24GB·NVIDIA / L2:INT4-QAT·4-bit / L3:vLLM | [Cesar7220](https://github.com/Cesar7220/Muse-Glimmer-1.5-30B-RTX3090) |
| RTX 3090 24GB（262.5W 限功耗） | bgeneto 优化引擎 | Q4_K | 256K | code ~113 单流 / ~176 聚合@3 流；两次 Q4_K 单流 88.2 / 106.9 | — | ±10% run-to-run（T=1.0）；3×256K 上下文aggregate 763（非单流） | — | L1:24GB·NVIDIA / L2:Q4_K·4-bit / L3:llama.cpp | [bgeneto](https://github.com/bgeneto/muse-glimmer-3090) |
| RTX 5090 Laptop / RTX 4000（inordic 配置） | inordic optimized（speed.py） | 4-bit | 83K | 76 chat / 204 agent / 512 复制 / 4,632 读 36K（live） | 1,653 @36K / 1,486 @83K | 三机对比；读 prompt 达 4,442–4,482（优化） | — | L1:24GB·NVIDIA / L2:Q4_K·4-bit / L3:llama.cpp | [inordic](https://github.com/inordic/Muse-glimmer-1-5-RTX5090M-RTX4000) |
| RTX 4090 24GB + 128GB DDR5（i9-13900K，Win11，桌面占用 ~1.05 GiB） | llama.cpp 本地审计（q8_0 KV，32768 ctx，Q4_K_M mmproj） | Unsloth UD-Q4_K_XL（15.69 GB / 4.50 BPW）与 UD-Q5_K_XL（21.78 GB / 6.25 BPW） | 32,768 | UD-Q4_K_XL 53.42/53.44/53.35（mean 53.40）tok/s；UD-Q5_K_XL 41.01–41.03（mean 41.02）；DFlash2 Q4 ~103 / Q5 ~80 | 2,378 @564 → 3,471 @22,719（Q4）；Q5 2,067 → 3,189 | 针测试全过；Q4 比 Q5 快 30%，剩 6.1 GiB vs 891 MiB VRAM | Q4 6.1 GiB free / Q5 891 MiB free（DFlash2 Q5 仅 649 MiB free） | L1:24GB·NVIDIA / L2:UD-Q·4-bit / L3:llama.cpp | [adeism](https://github.com/adeism/muse-glimmer-1.5-30b-rtx4090-audit) |
| RTX 3090 24GB（vLLM Ampere，INT4 变体） | vLLM + Marlin/Humming（INT4 16-bit activations） | INT4-vLLM / INT4-Hybrid / W4 | 3.2M KV pool | INT4-vLLM prose 95 / code 333；Meta INT4 plugin prose 79 / code 324；W4 prose 99 / code 277 | 2,555 @8K / 2,739 @131K（W6） | Top-1 90.21% / 92.67%（W4）vs BF16；GSM8K 0.9727；C4 aggregate 206–210（非单流） | 15.51 GiB（INT4-vLLM） | L1:24GB·NVIDIA / L2:INT4-QAT·4-bit / L3:vLLM | [guilhermedemelocabral](https://github.com/guilhermedemelocabral/muse-glimmer-1.5-int4-vllm-ampere) |

#### 32GB (10 runs)

| Hardware | Engine | Quant | Context | Decode tok/s | Prefill | Quality / conditions | Memory | Tags | Source |
|---|---|---|---|---|---|---|---|---|---|
| RTX 5090 32GB（CUDA/CUTLASS 原生） | filliptm muse-glimmer-cuda（自定义 CUDA Graph） | NVFP4 | 12K | 428.2 coding / 423.1 JSON（DFlash-2 无损） | 7,815 @512 / 8,951 @4K / 8,248 @12K | 16/16 质量 gate；768/768 位精确；aggregate另计 | — | L1:32GB·NVIDIA / L2:NVFP4·4-bit / L3:muse-inference | [filliptm](https://github.com/filliptm/muse-glimmer-cuda) |
| RTX 5090（sm_120a） | 自写 CUDA kernels + Rust 服务 + DSpark 投机解码 | Meta NVFP4 QAT + DFlash-2（DSpark） | 单流到 80 并发 | 单流 240.9 tok/s；B=8 227.4/流（1,819 聚合）；B=80 79.0/流（6,321.7 聚合） | — | ⚠ B=80/K=6/T=256 接受 83.5%；结构化 completion 单流 >400 tok/s | — | L1:32GB·NVIDIA / L2:NVFP4·4-bit / L3:vLLM | [surya501](https://github.com/surya501/muse-glimmer-5090) |
| RTX 5090 32GB | vLLM（upstream nightly） | Meta NVFP4 QAT + DFlash-2 | — | 单请求 204 tok/s（6 次中位 155–350）；4 并发 476 聚合（113–301/流） | 9,360 tok/s @2.9K；8,220 @21.7K | 草稿命中率随提示变化；同机 Qwen4-35B-A3B 对比 262 tok/s / 17,900 prefill | — | L1:32GB·NVIDIA / L2:NVFP4·4-bit / L3:vLLM | [leo-dcfa](https://github.com/leo-dcfa/muse-glimmer-1.5-vllm-rtx5090) |
| Whizzfer 引擎（NVFP4 + DFlash-2） | Whizzfer（官方 NVFP4 + DFlash-2） | NVFP4 QAT | 256K（3.7KB/t） | 183 单流；tool calls 183.1 / 123K warm 127.6 / 123K cold 116.6 | — | 1.25–1.90× vs baseline；3/3 needle @123K；99.98% prefix hit warm | — | L1:32GB·NVIDIA / L2:NVFP4·4-bit / L3:vLLM | [WhizzleWhizzle](https://github.com/WhizzleWhizzle/whizzfer) |
| RTX 5090 32GB（INT4，官方） | Meta muse-inference（blog 官方表） | INT4 QAT（INT4w/INT8a） | 128/512/2K/8K/32K/128K | 271.8 / 257.5 / 246.7 / 251.6 / 230.3 / 182.7 tok/s | 5.4K / 8.5K / 9.7K / 8.8K / 7.8K / 5.4K tok/s | 128K 输入时仍有 182.7 tok/s；官方单请求峰值 | 权重+1M KV ≈22.1 GiB（另需 2.5–3.5 GiB 缓冲） | L1:32GB·NVIDIA / L2:INT4-QAT·4-bit / L3:muse-inference | [Meta 官方博客 · Inference Thro…](https://research.meta.ai/blog/muse-glimmer-1-5) |
| RTX 5090 32GB（Unsloth Desktop） | Unsloth Desktop / llama.cpp | UD-Q4_K_XL（15.69 GB，从 Meta INT4 QAT 直转，99.90% 权重精确） | — | 170 tok/s（Unsloth 官方） | — | vs QAT 参考：mean KLD 0.01330（Meta 自带 GGUF 0.01348）；top-1 99.31% | 17 GB+ 显存/内存；1M KV 全注意力层估计 13 GiB | L1:32GB·NVIDIA / L2:UD-Q·4-bit / L3:llama.cpp | [Unsloth 官方文档（2026-12-19 更新…](https://unsloth.ai/docs/models/muse-glimmer) |
| RTX 5090 32GB（NVFP4，官方） | Meta muse-inference（blog 官方表） | NVFP4 QAT（Blackwell 原生） | 128/512/2K/8K/32K/128K | 258.6 / 258.5 / 254.5 / 245.6 / 226.7 / 162.1 tok/s | 4.0K / 10.4K / 12.9K / 11.6K / 10.0K / 6.8K tok/s | DFlash2 投机解码；batch=1；16 token/step | 权重+1M KV ≈21.8 GiB（另需 2.5–3.5 GiB 缓冲） | L1:32GB·NVIDIA / L2:NVFP4·4-bit / L3:muse-inference | [Meta 官方博客 · Inference Thro…](https://research.meta.ai/blog/muse-glimmer-1-5) |
| RTX 5090 32GB（NVFP4，1M ctx） | vLLM + Triton 融合（patch_muse_fusions.py） | NVFP4 QAT（W4A4） | 1,048,576 tok | 161 prose / 341–376 reasoning（峰值 433）/ 256–296 code @T1.0 | 11.6K @1K / 9.5K @32K / 3.5K @346K | C4 aggregate 818–878（246/流）；1M 全上下文；DFlash 15 | 17.43 GB 权重 + 1.87 GB drafter | L1:32GB·NVIDIA / L2:NVFP4·4-bit / L3:vLLM | [mxfp0](https://github.com/mxfp0/Muse-Glimmer-1.5-30B-NVFP4-RTX-5090) |
| RTX 5090（NVFP4，GEMV 优化） | bloomery attention GEMV 核 | NVFP4 | depth 128 / 4096 | 31.9 → 82.2（+157.7%）；depth 4096 31.78 → 81.2 | — | ⚠ PR 一手 A/B；置信区间 ±0.24 | — | L1:32GB·NVIDIA / L2:NVFP4·4-bit / L3:muse-inference | [midagedev/bloomery PR #139…](https://github.com/midagedev/bloomery/pull/1390) |
| Intel Arc Pro B65 32GB（20 Xe 核） | xe-serve 0.17.0-rc.1 | INT4 QAT（fractional_q4，INT4 KV） | 262K（KV int4） | 29.19 串行 / 67.09 DFlash-2 K15（接受 12-20%） | 1,564 @13.3K / 1,069 @62.4K | 非官方验证卡；C1；reasoning xhigh；精度 gate 见 issue | 19.4 GB used / 13.3 GB free | L1:32GB·Intel / L2:INT4-QAT·4-bit / L3:vLLM | [SergiioB xe-serve issue #2…](https://github.com/SergiioB/xe-serve/issues/209) |

#### 48GB+ / multi (13 runs)

| Hardware | Engine | Quant | Context | Decode tok/s | Prefill | Quality / conditions | Memory | Tags | Source |
|---|---|---|---|---|---|---|---|---|---|
| NVIDIA V100 16/32GB（sm80/sm86，250W）+ RTX 3090 对照 | native fractional_q4 backend + vLLM serving | Meta fractional_q4（native sm80/sm86 CUDA kernels） | 2K–128K | V100 250W 单流 prose 160 / code 401 / counting 691 tok/s；8 流 609/1,369/2,622；3090 lossless 132/312/533 | 4,784 @2K / 4,376 @32K / 3,198 @128K（V100 250W） | ⚠ 8 用户aggregate；180W 档 141/352/604；同权重 3090 lossless | 2.86M KV tokens | L1:48GB+·NVIDIA / L2:INT4-QAT·4-bit / L3:vLLM | [snailbrainx](https://github.com/snailbrainx/muse-glimmer-1.5-sm80) |
| 2× RTX 3090 24GB（NVFP4） | LogosIsLife vLLM 配方 | NVFP4 + Exact INT4 | 262K | tool 337 / SQL 322 / code 314 / math 311 / image 307 / JSON 301；prose 181 | — | 结构化 300+ 单流；8 流aggregate ~520（非单流）；515K 提示下降 16 tok/s | — | L1:48GB+·NVIDIA / L2:NVFP4·4-bit / L3:vLLM | [LogosIsLife](https://github.com/LogosIsLife/muse-1.5-nvfp4-2x3090) |
| 2× RTX PRO B5000 + A4000（4 GPU 异构） | nvblink v0（异构推理引擎） | NVFP4（官方 .pte） | 32K | 320.0 output tok/s（4GPU 异构）/ 299.8（2× B5000 DP） | 16,962 tok/s uncached prefill | 117.21 turns/min；3 层前缀缓存 63-64% 命中 | — | L1:48GB+·NVIDIA / L2:NVFP4·4-bit / L3:muse-inference | [jbellis/nvblink](https://github.com/jbellis/nvblink) |
| 4× RTX 3090 24GB（TP4，Full BF16 1M） | vLLM #75696 + PyNCCL + DFlash-2 | BF16（NVFP4 drafter） | 1M（1.10M BF16 KV）LM | 220.6 R1 / 148.5 C1（Full BF16） | 3,081 / 3,032 | quality GOLD/PASS（99.36% comb）；4-bit 档 358.0 R1 | 1,222.4 W 均功耗 | L1:48GB+·NVIDIA / L2:BF16·FP / L3:vLLM | [TheInfamousJrod](https://github.com/TheInfamousJrod/muse-glimmer-1.5-30b-sm86-sm120-tuning) |
| RTX PRO 5000 72GB（SM120，1×） | Linux NVFP4 recipe | NVFP4 + MXFP8 prefill | 近 1M（仅 32K 通过检索） | 192.54 / 210.95（two-turn coding） | 2,849 / 4,350（~6,300→1,230 @长上下文） | 32K 针通过，近 1M 失败；TTFT 5→853s | — | L1:48GB+·NVIDIA / L2:NVFP4·4-bit / L3:vLLM | [joneswatw46](https://github.com/joneswatw46/muse-30b-rtx5000) |
| 2× Tesla V100-SXM2 32GB（NVLink2，TP2） | llama.cpp e922afc6e + Volta 补丁 | UD-Q4_K_XL | 128K | code 191.1（峰 212.8）/ reasoning 104.3 / 32K 254.0 / 128K 224.3 | — | C2/C4 aggregate 172.1 / 174.9；Hard IQ 峰值 323.8 | — | L1:48GB+·NVIDIA / L2:UD-Q·4-bit / L3:llama.cpp | [kukukalaz llama-volta-glim…](https://github.com/kukukalaz/llama-volta-glimmer) |
| RTX PRO 6000 Blackwell 96GB（Colab G4） | llama.cpp 76559a2 / vLLM 0.35.0 | INT4 Q4_K / Q8_0 / BF16 | 32K（vLLM BF16） | 171.86 Q4_K+DFlash（峰值 207.4）；BF16 25.2 | 560–2,849（按长度/引擎） | peak aggregate 726.14 @C32（非单流）；32K BF16 36.66 @C4 | 21.9 GB（INT4）/ 86.1 GB（BF16 32K） | L1:48GB+·NVIDIA / L2:Q4_K·4-bit / L3:llama.cpp·vLLM | [thehenrylabsdev](https://github.com/thehenrylabsdev/muse-glimmer-1.5-benchmark) |
| AMD Strix Halo（gfx1151，128GB） | snailbrainx llama.cpp patches（prefill 优化） | Q4_K + DFlash-2 | 2K–28.8K | lists 155.1 / code 64.1 / prose 34.7；长上下文 39.1–50.3 | 673 @2K / 654 @8K / 628 @16K / 596 @28.8K | prefill 2.01–2.41× vs upstream；12,819 tok 多轮 67.5 vs 12.6 | — | L1:48GB+·AMD / L2:Q4_K·4-bit / L3:llama.cpp | [snailbrainx](https://github.com/snailbrainx/muse-glimmer-1.5-strix-halo) |
| NVIDIA CMP 170HX 80GB（GA100 sm80，175W） | vLLM 0.35 dev（BF16 KV，chunked prefill 8192） | W8A8 INT8 / LiberShift W8A8（Recipe） | 8K prefill / 1K in-512 out | Recipe 40.1 @C1（BF16 20.9 / W8A8 31.3）；C4 147.6；C16 459.3 | 3,992 @8K（Recipe） | prefill 受 175W 功耗限制；BF16 tensor core；GSM8K 等质量见 README | — | L1:48GB+·NVIDIA / L2:INT4-QAT·混合 / L3:vLLM | [kprinssu](https://github.com/kprinssu/muse-glimmer-170hx) |
| Intel Arc Pro B70（1×） | B-Line GPU 1.4.0（xe-serve 系） | INT4 | 32K | 23.7–25.3 | 1,370–1,410 @4K / 1,302 @32K | PR 一手实测；1×B70 | — | L1:48GB+·Intel / L2:INT4-QAT·4-bit / L3:vLLM | [nxtlvlyt/b-line PR #52](https://github.com/nxtlvlyt/b-line/pull/52) |
| 2× Intel Arc Pro B70（SYCL/Level-Zero） | muse-glimmer-intel-serve（oracle-first） | BF16 + Q8 DFlash-2 assistant | 2,048 | 18.37 纯 BF16；DFlash code 98 / list 157 / story 22 | 2,442 @2,048 | 12 项测试全过；BF16 为 2×B70；Q8 drafter | — | L1:48GB+·Intel / L2:BF16·FP / L3:muse-inference | [mjsabby](https://github.com/mjsabby/muse-glimmer-intel-serve) |
| 1× / 2× DGX Spark GB10（TP1/TP2） | PlusTen-AI GB10 专用内核 | NVFP4（W4A4，GB10 专用核） | 8K | TP2 code 80.4 / JSON 84.3；TP1 code 47.2（1 agent） | — | TP2 4 并发 JSON 310.9 aggregate（非单流） | — | L1:48GB+·NVIDIA / L2:NVFP4·4-bit / L3:vLLM | [PlusTen-AI](https://github.com/PlusTen-AI/Muse-Glimmer-1.5-TP1-2) |
| NVIDIA Blackwell RTX PRO 6000 96GB / RTX 5090 32GB / 24GB / 16GB | NVIDIA Hyperflare（Rust helios）native Blackwell kernels | EXL3 3.0–5.0 bpw + DFlash-2 QAT W4A16_NVFP4 | 1M（≥32GB）/ 256K（24GB）/ 128K（16GB） | —（README 给配置档位与收据，未在首页列速度） | — | ⚠ 每个数字带 receipt；4.0bpw 32GB 档 256K ctx / 8 并发；16GB 档 3.0bpw 128K | 16GB 档 KV 13.793 GiB（<14.5 GiB gate） | L1:48GB+·NVIDIA / L2:UD-Q·3-bit / L3:vLLM | [aktor-lab](https://github.com/aktor-lab/Muse-Glimmer-1.5-30B-Hyperflare) |

#### Unified RAM (16 runs)

| Hardware | Engine | Quant | Context | Decode tok/s | Prefill | Quality / conditions | Memory | Tags | Source |
|---|---|---|---|---|---|---|---|---|---|
| Apple M5 Ultra（512GB，Metal 4） | 自写 EXL3/NAX kernels（Metal 4 FlashAttention + GEMM） | EXL3 4.0/3.5/3.0/2.5 bpw + Q4 NAX DFlash-2 | 1M 上下文，4K–35K prefill | 4.0 bpw spec avg 177.6 / 结构化 344.1；2.5 bpw 15.94 GiB plain 50.5 / spec 155.5 tok/s | 1,412–1,527 tok/s 冷 prefill（4K→35K） | ⚠ 10/10 logic、49/50 GSM8K、6/6 vision、18/18 structured、0/64 投机不一致 | 2.5 bpw 15.94 GiB | L1:统一内存·Apple / L2:UD-Q·2-bit / L3:llama.cpp | [cantkow](https://github.com/cantkow/muse-glimmer-15-30b-exl3-m5-ultra) |
| NVIDIA DGX Spark GB10（121.6 GiB 统一内存，arm64） | vLLM 0.36 nightly（Humming W4A16/W4A4 + FlashInfer + 概率/块 DFlash-2） | Meta NVFP4 QAT（17.4 GB）+ DFlash-2（1.9 GB） | 1,048,576 单请求；KV 池 9.6M（可选 17.5M）token | C1 code 76.7 / prose 54.5 / reasoning 80.4 tok/s；C32 聚合 code 1,128.1 / prose 515.3 | — | C64 aggregate code 1,273.4 / prose 762.9；64 并发 0 错误；4/4 针（最大 KV 档） | 活动权重 15.052 GB + drafter 1.870 GB = 16.922 GB | L1:统一内存·NVIDIA / L2:NVFP4·4-bit / L3:vLLM | [tonyd2wild](https://github.com/tonyd2wild/Muse-Glimmer-1.5-30B-NVFP4-DGX-Spark) |
| Apple M5 Max（Pulsar 1.4.0） | Pulsar 1.4.0 + DFlash2 draft | 4-bit（MLX，text） | — | chat 72–121 / code edits 145–156（Meta 官方 50–55.6 对照） | — | 2026-12-19 新增；与 Meta 官方同卡对照 | — | L1:统一内存·Apple / L2:Q4_K·4-bit / L3:MLX | [loopai-hq/pulsar](https://github.com/loopai-hq/pulsar) |
| AMD Strix Halo 96GiB（Ryzen AI Max+ 395，Vulkan ROCm） | llama.cpp patched Vulkan（ub=1024）+ MTP n=1 | Q4_K GGUF（14.60 GiB）+ q8_0 KV | 131K；4 prompts 并发 | 12 任务 French bench 47.1 t/s；裸 tg128 34.0；DFlash2 code 31–54.5（accept 60–98%） | pp512 629.0 / pp2048 791.3；长 prefill 749→609 @37K→126K | ⚠ n=6 甜点，n=9 遇 Vulkan GEMM cliff；服务器 4 prompt 41.40 tok/s aggregate | — | L1:统一内存·AMD / L2:Q4_K·4-bit / L3:llama.cpp | [iamsupersocks](https://github.com/iamsupersocks/strix-halo-llm-bench) |
| Apple M5 Max（官方） | Meta muse-inference / ExecuTorch（blog 官方表） | INT4 QAT（Apple Neural Accelerator） | 128/512/2K/8K/32K/128K | 55.6 / 54.8 / 50.0 / 50.0 / 49.8 / 45.8 tok/s | 1.4K / 1.5K / 1.4K / 1.3K / 1.2K / 812 tok/s | M5 Max 每步验证 8 token（1 anchor + 7 drafted），其他设备 16 | 统一内存 32GB 档 | L1:统一内存·Apple / L2:INT4-QAT·4-bit / L3:muse-inference | [Meta 官方博客](https://research.meta.ai/blog/muse-glimmer-1-5) |
| AMD RDNA3（gfx1100 / 8060S iGPU，Windows Vulkan + ROCm HIP） | llama.cpp Vulkan patches（prefill +25%）+ DFlash2 n_max 12 | Q4_K GGUF（15.686 GB） | pp512/2048 | plain tg128 41.0 tok/s；DFlash2 warm 90.5（n_max 12）；8060S iGPU 14.4 | pp512 854.7（+24.5%）/ pp2048 830.5–843.4；8060S 360.5 | ⚠ ROCm HIP：pp512 979.7 / pp2048 994.2、tg128 38.5、DFlash2 92.8（n_max 11） | — | L1:统一内存·AMD / L2:Q4_K·4-bit / L3:llama.cpp | [FeliksMaks](https://github.com/FeliksMaks/MuseGlimmer-AMD) |
| NVIDIA DGX Spark GB10（121.6GiB，arm64，~273 GB/s） | SGLang day-0 PR #59492 + cuDNN FP4 + DFlash-2（Docker） | Meta NVFP4 QAT + DFlash-2 | 1M+ | SGLang 单请求 38–40 tok/s；4 并发 117–138；llama.cpp INT4 备选 ~13 plain | FP4 FFN prefill 是 llama.cpp 2×；8K prompt 缓存复用 0.27 s | 工具调用/视觉/agent loop 实测；输出不变 | 273 GB/s 带宽上限；plain decode ~13 tok/s | L1:统一内存·NVIDIA / L2:NVFP4·4-bit / L3:vLLM | [dedene](https://github.com/dedene/Muse-Glimmer-1.5-30B-DGX-Spark) |
| 2× NVIDIA DGX Spark GB10（121GiB 统一，TP2 over RoCE） | llama.cpp TP2（layer split） | Meta INT4 Q4_K（~14.59 GiB）+ DFlash-2 | 256K；单卡 1M | TP2+DFlash2 code 68.9–146.0 / reasoning 76.4–93.1 / prose 35.8–38.4 tok/s；TP1 code 34.7 | 2,010→1,801 tok/s（TP2）；8K 1,956、16K 1,943、32K 1,876 | 每卡权重 7.65 GiB；8K 8 并发 64.1 tok/s | 7.65 GiB/卡 + 1.9 GB drafter | L1:统一内存·NVIDIA / L2:INT4-QAT·4-bit / L3:llama.cpp | [floriandewes](https://github.com/floriandewes/Muse-Glimmer-1.5-30B-2DGX-Sparks) |
| AMD Strix Halo（gfx1151，128GB 统一内存） | Gufo + GGML ROCm extension | Q4_K GGUF + Gufo extension | — | code 15.2 → 87.3、math 15.2 → 88.8、prose 15.2 → 26.0 tok/s（DFlash2 前后） | 748 tok/s prompt | ⚠ Gufo 引擎扩展 | — | L1:统一内存·AMD / L2:Q4_K·4-bit / L3:llama.cpp | [franzmoca](https://github.com/franzmoca/muse-glimmer-gufo-extension) |
| Apple M2 Pro 16GB（200 GB/s，Metal 工作集 12,124 MiB） | oMLX + oQe WLS MLX + MLX DFlash-2 drafter（bit-exact QAT） | oQe WLS MLX（imatrix-weighted 2/3-bit）+ Meta QAT DFlash-2 | 32K 混合 Q4_1/F16 SWA KV | tool call 34.0、reasoning 29.7、math 27.4、Python code 22.1 tok/s；官方 Q4_K GGUF 在此卡仅 0.08 t/s（swap） | 80.1 tok/s @5K cold prefill | ⚠ tool/math/code 功能测试 PASS；oQe 10.8G PPL 8.40 vs Q8_0 7.77；零 OOM、零 sudo | 默认 12,124 MiB Metal 工作集内 | L1:统一内存·Apple / L2:UD-IQ·2-bit / L3:MLX | [VibeCodyH](https://github.com/VibeCodyH/glimmer15-16gb-mac) |
| Apple M5 Pro Mac mini 64GB（307 GB/s，macOS 27.2.1） | llama.cpp 4-bit（作者实测，temp 0，reasoning low，256 gen） | llama.cpp 4-bit INT4 Q4_K（Meta QAT GGUF） | 512 / 128K，KV 满 1,048,576 | 18.23 tok/s@512 / 12.80 tok/s@128K；DFlash2 视觉核查 71.85（56/75 draft 接受） | 321.96 tok/s@16K / 234.64@128K；TTFT 559.61 s@128K | Fixed Quality Suite v1 50/50（math 20/20、code 10/10、IF 10/10、tool 5/5、32K 针 5/5） | 30.029 GB RSS@1M；KV 13,390 MiB@1M（494 MiB@32K） | L1:统一内存·Apple / L2:Q4_K·4-bit / L3:llama.cpp | [pratikgx](https://huggingface.co/datasets/pratikgx/muse-glimmer-15-30b-m5-pro-mac-mini-bench) |
| Apple Mac（oMLX pinned build） | avifenesh glimmer15-mac-recipe（pinned oMLX） | 4-bit | 64K | 中位 17.4 tok/s（5 轮 session） | 冷读首 token 163s / 次轮 2.08s @64K | 64K 冷/热对比；pinned 构建版本见 README | — | L1:统一内存·Apple / L2:Q4_K·4-bit / L3:MLX | [avifenesh](https://github.com/avifenesh/glimmer15-mac-recipe) |
| Apple M5 Pro Mac mini 64GB（MLX 4-bit） | MLX 4-bit（同作者三构建横评） | MLX 4-bit（Meta QAD INT4） | 512 / 128K，KV 满 1M | 14.97 tok/s@512 / 12.07 tok/s@128K | 285.36 tok/s@16K / 231.07@128K；TTFT 567.74 s | Fixed Quality Suite v1 50/50（与 llama.cpp/8-bit 同为满分） | 28.851 GB MLX active@1M；磁盘 16.506 GB | L1:统一内存·Apple / L2:INT4-QAT·4-bit / L3:MLX | [pratikgx](https://huggingface.co/datasets/pratikgx/muse-glimmer-15-30b-m5-pro-mac-mini-bench) |
| Apple M1 Mac mini 16GB | MLX + 自写 Metal kernels + DFlash-2 | 选择性 EXL3：12 层 4-bit + 40 层 3-bit（DGX Spark 校准 gate/up） | 短提示；16K 检索 | 13 短提示三遍 10.21 tok/s；DFlash2 10.51（基线 4.56）；16K 检索 6.81 tok/s（首 token ~10 分钟） | — | ⚠ DFlash2 与基线 token 序列完全一致（5 提示） | 16GB 统一内存内 | L1:统一内存·Apple / L2:UD-Q·3-bit / L3:MLX | [atbender](https://github.com/atbender/glimmer-1.5-16gb-mac) |
| Apple M5 Pro Mac mini 64GB（MLX 8-bit） | MLX 8-bit（同作者三构建横评） | MLX 8-bit oQ8e（~8.98 bpw，社区重打包） | 512 / 128K，KV 满 1M | 9.83 tok/s@512 / 8.61 tok/s@128K（预热更慢，但 prefill 最快） | 398.12 tok/s@16K / 333.39@128K；TTFT 393.49 s（比 4-bit 早 174 s 出首 token） | ⚠ Fixed Quality Suite v1 50/50；8-bit 未带来质量提升 | 43.651 GB MLX active@1M；磁盘 33.441 GB | L1:统一内存·Apple / L2:oQ8e·8-bit / L3:MLX | [pratikgx](https://huggingface.co/datasets/pratikgx/muse-glimmer-15-30b-m5-pro-mac-mini-bench) |
| Apple M5 Ultra 96GB（64 核 GPU，macOS 27.2） | ExecuTorch a1430ab + Helion 核（muse-inference 0.1.0rc6） | INT4 QAD / Q8_0 | 32K | INT4 Helion 67.2 @32k（vs 无核 41.1）；Q8_0 78.9 @32k | 2,010 @32K | 12/12 coding 正确；峰值 RAM INT4 17.9GB vs Q8_0 36.3GB | 17.9 GB（INT4） | L1:统一内存·Apple / L2:INT4-QAT·4-bit / L3:muse-inference·llama.cpp | [pytorch/executorch issue #…](https://github.com/pytorch/executorch/issues/27085) |

#### Server / accelerator (8 runs)

| Hardware | Engine | Quant | Context | Decode tok/s | Prefill | Quality / conditions | Memory | Tags | Source |
|---|---|---|---|---|---|---|---|---|---|
| NVIDIA A100（官方） | Meta muse-inference（blog 官方表） | INT4/NVFP4 QAT | 128/512/2K/8K/32K/128K | 218.8 / 216.7 / 212.3 / 202.1 / 175.3 / 114.9 tok/s | 3.2K / 5.1K / 5.4K / 5.2K / 4.7K / 3.4K tok/s | 数据中心参考 | — | L1:服务器·服务器卡 / L2:INT4-QAT·4-bit / L3:muse-inference | [Meta 官方博客](https://research.meta.ai/blog/muse-glimmer-1-5) |
| AMD MI300X（官方，AMD 桌面代理） | Meta muse-inference（blog 官方表） | INT4/NVFP4 QAT | 128/512/2K/8K/32K/128K | 160.0 / 159.8 / 144.3 / 134.7 / 117.8 / 81.1 tok/s | 2.3K / 2.9K / 3.1K / 2.9K / 2.3K / 1.1K tok/s | 官方注明 MI300X 作为 AMD 桌面 GPU 代理 | — | L1:服务器·AMD / L2:INT4-QAT·4-bit / L3:muse-inference | [Meta 官方博客](https://research.meta.ai/blog/muse-glimmer-1-5) |
| Google Colab TPU v6e-1（Trillium，31.24GiB） | trillengine（Maya+Basalt+vLLM-TPU 综合） | INT4（100% all-in-HBM） | — | 64.7 单流（15.45ms/tok）；Astra Tree M32 521.7 math / DFlash M16 506.5 JSON | — | 100% 输出一致（math/code/JSON/explanation）；20× vs naive；⚠ 8,579 aggregate不计单流 | 16.7 / 31.24 GiB | L1:服务器·TPU / L2:INT4-QAT·4-bit / L3:muse-inference | [novagwamrtx-hub/trillengin…](https://github.com/novagwamrtx-hub/trillengine) |
| NVIDIA DGX Spark GB10（128GB 统一内存，BF16） | vLLM 0.35.0（BF16 权重） | BF16 | — | 17–22（带 drafter）/ 4.3（无 drafter） | — | 同 greedy 测试 drafter 4× 提速；NVFP4 构建在 vLLM 0.35.0 加载失败 | ~74 GB serving | L1:服务器·NVIDIA / L2:BF16·FP / L3:vLLM | [janaavula](https://github.com/janaavula/Muse-Glimmer-1.5-DGX-Spark) |
| Ascend 950PR 128GB HiBL（arch35，1×） | SGLang NPUGraph + TileLang 核 | BF16 / 在线 MXFP8 | 长 SWA 3,048 tok | BF16 27.16 / BF16+DFlash 131.57 / MXFP8+DFlash 258.75（peak 374.2） | — | GSM8K 10/10；greedy parity EXACT；c=32 aggregate 899.84 | 128 GB HiBL | L1:服务器·NPU / L2:BF16·混合 / L3:SGLang | [sgl-project/sglang issue #…](https://github.com/sgl-project/sglang/issues/59629) |
| NVIDIA DGX Spark GB10（NVFP4 + DFlash-2） | vLLM + Meta 官方 DFlash-2 drafter | NVFP4 QAT | — | 无 drafter 14.7 → DFlash-2 15 draft 44.7–45.4（~3.1×）；8 draft 35.7 | — | 每提示 34（prose）–77（code）；平均接受 2–4 token/step；GB10 带宽 ~273 GB/s | 17 GB NVFP4 权重 | L1:服务器·NVIDIA / L2:NVFP4·4-bit / L3:vLLM | [abhishek085](https://github.com/abhishek085/Muse-Glimmer-1.5-30B-DGX-Spark) |
| NVIDIA DGX Spark GB10（多会话 agent） | spark-muse-recipe（ Atlantis 引擎） | NVFP4 | ~90K | 1 会话 53 / 4 会话 26–28 / 8 会话 19 each | — | 对比 baseline 1 会话 29–38、4 会话 17–18；8 会话 baseline 不支持（4 slots） | — | L1:服务器·NVIDIA / L2:NVFP4·4-bit / L3:vLLM | [edihasaj](https://github.com/edihasaj/spark-muse-recipe) |
| 官方基准（AA Intelligence Index v5.0.2） | Meta 官方评测（xhigh 推理强度） | BF16 原权重 | — | —（质量分） | — | AA 智能指数 34；DeepSWE v1.1 74.1；Terminal-Bench 4.1 34.9；AutomationBench 65.0；每任务输出 66.2K token | BF16 59.6 GB + 草稿 5.5 GB | L1:服务器·服务器卡 / L2:BF16·FP / L3:vLLM·SGLang | [Meta 官方模型卡](https://huggingface.co/meta-models/Muse-Glimmer-1.5-30B) |

#### Multi-GPU (3 runs)

| Hardware | Engine | Quant | Context | Decode tok/s | Prefill | Quality / conditions | Memory | Tags | Source |
|---|---|---|---|---|---|---|---|---|---|
| 2× RTX 3090 24GB（NVLink，240W，TP2） | vLLM PR #75696 + glimmer_q4 插件 + Triton attn | Meta fractional INT4（glimmer_q4 W4A8 Triton） | 262,144/请求；KV 池 1,683,882 token | code 553 tok/s@C1 / 854@C16；tool 524；prose 129@C1 / 281@C16 | 8K 2,461 / 32K 2,163 / 100K 1,568 / 200K 1,060 tok/s；TTFT 0.12 s（短） | 提示套件 27/28 通过；8K–200K 针 6/6 命中；草稿接受 code 66% 中位 | 每卡最高 22.6 / 23.6 GiB | L1:多卡·NVIDIA / L2:INT4-QAT·4-bit / L3:vLLM | [tonyd2wild](https://github.com/tonyd2wild/Muse-Glimmer-1.5-30B-vLLM-2x-RTX3090) |
| 2× RTX 3090 24GB（NVLink，TP2，prefill 档） | vLLM PR #75696 + glimmer_q4，TIER=prefill | Meta fractional INT4 + BF16 KV（FlashAttention） | 262,144；KV 池 1,032,204 token | code 387 tok/s@C1 / 844@C16（另一路其他流量干扰） | 100K 首 token 48.1 s（2,146 tok/s）；8K 2,690 / 32K 2,556 tok/s | 针 4/4（8K–100K）；长文档单任务最快档 | 每卡 ~22.6 GiB | L1:多卡·NVIDIA / L2:INT4-QAT·4-bit / L3:vLLM | [tonyd2wild](https://github.com/tonyd2wild/Muse-Glimmer-1.5-30B-vLLM-2x-RTX3090) |
| 2× RTX 3090 24GB（NVLink，layer split） | llama.cpp master a4e65a86 + PR #35153/#35154 | Meta INT4 QAT Q4_K GGUF（无损重打包，19.2 GB 全套） | 1,048,576 KV 池 / 8 slot；单请求 262,144 | tool 259/260 · code 231/215 · reasoning 189 · prose 88 tok/s；3 流聚合 code 320 | 16K 1,652 / 46K 1,689 tok/s；TTFT 10 s@16K | 80K 针命中；视觉 OCR→JSON/形状计数/多图、并行/嵌套工具调用通过 | 19,964 + 17,258 MiB；global KV q4_1 仅 4.06 GiB@1M（f16 为 13.0 GiB） | L1:多卡·NVIDIA / L2:Q4_K·4-bit / L3:llama.cpp | [tonyd2wild llama.cpp 仓](https://github.com/tonyd2wild/Muse-Glimmer-1.5-30B-2x-RTX3090) |

## TL;DR

- **32GB single GPU -> RTX 5090 INT4 + DFlash2**: official 271.8 tok/s @128 input, still 182.7 at 128K ([Meta blog](https://research.meta.ai/blog/muse-glimmer-1-5)).
- **DFlash-2 gain depends on scenario**: draft acceptance code 45–51% / tool 57–61% / prose only 12–14%; the 88->215 jump is on high-repetition code ([tonyd2wild](https://github.com/tonyd2wild/Muse-Glimmer-1.5-30B-2x-RTX3090)).
- **1M context comes from KV quantization**: 13 global layers use q4_1, 1M KV only 4.06 GiB (13.0 GiB at f16), fits two 3090s ([tonyd2wild](https://github.com/tonyd2wild/Muse-Glimmer-1.5-30B-2x-RTX3090)).
- **On Mac, llama.cpp Q4_K is fastest**: M5 Pro 64GB 18.23 tok/s @512; all three builds (llama.cpp / MLX 4-bit / MLX 8-bit) fit full 1M KV and score 50/50 on the quality suite ([pratikgx](https://huggingface.co/datasets/pratikgx/muse-glimmer-15-30b-m5-pro-mac-mini-bench)).
- **Unsloth UD-Q4_K_XL 170 tok/s @RTX 5090**: 15.69 GB, 99.90% weights exact vs Meta QAT checkpoint; UD 13-tier Top-1 88.87–98.60% ([Unsloth](https://unsloth.ai/docs/models/muse-glimmer)).
- **Official AA index 34 / DeepSWE 74.1**: 15 of 17 benchmarks are best-in-class; 66.2K output tokens/task, 68% fewer than Qwen4-35B-A3B (205.1K) ([Meta card](https://huggingface.co/meta-models/Muse-Glimmer-1.5-30B)).
- **Apache 2.0**: weights and the muse-inference engine are open source and commercially usable.
- **Community first-hand runs across 7 platforms** (65 runs, three sweeps): NVIDIA / Apple / AMD / Intel / Ascend NPU / Google TPU / server cards. Representative: RTX 5090 NVFP4 full-1M 341-376 ([mxfp0](https://github.com/mxfp0/Muse-Glimmer-1.5-30B-NVFP4-RTX-5090)), RTX 5090 native CUDA 428 ([filliptm](https://github.com/filliptm/muse-glimmer-cuda)), V100 16GB full-VRAM DFlash 331 ([VoltaXceed](https://github.com/wjsghk7664/VoltaXceed-Dense)), Intel Arc B70 DFlash 98 ([mjsabby](https://github.com/mjsabby/muse-glimmer-intel-serve)), Ascend 950 NPU 258.8 ([SGLang](https://github.com/sgl-project/sglang/issues/59629)), Google TPU v6e-1 64.7 ([trillengine](https://github.com/novagwamrtx-hub/trillengine)), M5 Ultra Helion 67.2 ([executorch](https://github.com/pytorch/executorch/issues/27085)) - [wave 1](assets/community/github-2026-12-19/README.md) / [wave 2](assets/community/github-2026-12-19b/README.md) / [wave 3](assets/community/github-2026-12-20/README.md).

**Aliases:**

| Form | Meaning |
| --- | --- |
| `Muse-Glimmer-1.5-30B` | Official HF repo name (BF16 full precision) |
| `Muse Glimmer 1.5` | Official product name (Meta Superintelligence Labs) |
| `Muse-Glimmer-1.5-30B-GGUF` | Official GGUF (INT4 Q4_K + mmproj + DFlash-2 drafter) |
| `Muse-Glimmer-1.5-30B-NVFP4` | Official NVFP4 QAT (Blackwell) |
| `Muse-Glimmer-1.5-30B-INT4` | Official INT4 QAT (for engine authors / custom converters) |

### Key charts: author & community benchmarks

Per-tier quality cost in section 2; cross-model quality in the panorama above and [decision tool](assets/decision.html). The 8 charts below mirror the layout of the sister repos, with data from all 65 first-hand runs in this repo (Meta official / Unsloth / pratikgx / tonyd2wild plus 14 community repos - see [full detail](#full-detail-all-65-runs-grouped-by-tier-descending-by-representative-speed-within-tier)).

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
