# GitHub 社区一手实测（2026-12-19 集中收录）

> 本档案汇总 2026-12-19 在 GitHub 上发现并核验的 Muse Glimmer 1.5 30B 一手实测仓。每条数字来自各仓自己的 README（作者实测），非聚合站转述。收录时逐条核对了硬件、引擎、量化与条件；⚠️ 表示衍生/定制权重或定制引擎，不与官方原版权重混排。

## NVIDIA

| 仓库 | 硬件 | 量化 / 引擎 | 一手实测要点 |
|---|---|---|---|
| [lucataco/Muse-Glimmer-1.5-RTX-4090](https://github.com/lucataco/Muse-Glimmer-1.5-RTX-4090) | RTX 4090 24GB 400W | INT4 Q4_K + 打补丁 llama.cpp（fused Q4_1 MMA FA、AVX2 Top-K） | 单流 code 190–222；100K 后续 146.6；400K 78–118；4 流 486–534；655K 统一 KV；22,396 MiB @524K |
| [danbunnell/muse-glimmer-1.5-rtx3090](https://github.com/danbunnell/muse-glimmer-1.5-rtx3090) | RTX 3090 24GB 300W | ⚠ EXL3 4bpw + fused kernels | code 307 HumanEval / 286 GSM8K；prose 102–126（266 sustained）；1M 档 20.4 GiB；HumanEval 39/40、GSM8K 40/40 |
| [batschu/Muse-Glimmer-1.5-30B-RTX5090M-vLLM](https://github.com/batschu/Muse-Glimmer-1.5-30B-RTX5090M-vLLM) | RTX 5090M Laptop 24GB | NVFP4 + vLLM v2（概率/块 DFlash-2、SM120 fusions） | reasoning 189.7（194.3 peak）；greedy 198.5；C4 482.8；512K Vision / 1M Text-Only；无 DFlash2 仅 41.3 |
| [NevermindNilas/glimmer-turbo](https://github.com/NevermindNilas/glimmer-turbo) | RTX 3090 24GB | ⚠ 紧凑 INT4 kernels + lossless draft trees | 长上下文 C++ 41→156→272 tok/s（stock→turbo）；VRAM 17,882 vs stock 19,150 MiB |
| [adeism/muse-glimmer-1.5-30b-rtx4090-audit](https://github.com/adeism/muse-glimmer-1.5-30b-rtx4090-audit) | RTX 4090 24GB + 128GB DDR5 | Unsloth UD-Q4_K_XL / UD-Q5_K_XL 对照 | Q4 53.40 / Q5 41.02 tok/s（Q4 快 30%）；DFlash2 Q4 ~103 / Q5 ~80；prefill 2,067–3,471 |
| [Cesar7220/Muse-Glimmer-1.5-30B-RTX3090](https://github.com/Cesar7220/Muse-Glimmer-1.5-30B-RTX3090) | RTX 3090 24GB 300W | INT4 + vLLM + DFlash2，128K | 129K prompt 首 token 94.55 s，缓存后 0.39 s；生成 ~131.5 tok/s |
| [surya501/muse-glimmer-5090](https://github.com/surya501/muse-glimmer-5090) | RTX 5090 sm_120a | ⚠ 自写 CUDA + Rust + DSpark | 单流 240.9；B=8 227.4/流（1,819 聚合）；B=80 79.0/流（6,321.7 聚合） |
| [leo-dcfa/muse-glimmer-1.5-vllm-rtx5090](https://github.com/leo-dcfa/muse-glimmer-1.5-vllm-rtx5090) | RTX 5090 32GB | NVFP4 + upstream vLLM | 单请求 204（中位 155–350）；4 并发 476；prefill 9,360 @2.9K / 8,220 @21.7K |
| [snailbrainx/muse-glimmer-1.5-sm80](https://github.com/snailbrainx/muse-glimmer-1.5-sm80) | V100 sm80/sm86（250/180W）+ RTX 3090 | ⚠ native fractional_q4 + vLLM | V100 250W prose 160 / code 401 / counting 691；8 流 609/1,369/2,622；prefill 4,784 @2K；3090 lossless 132/312/533 |
| [aktor-lab/Muse-Glimmer-1.5-30B-Hyperflare](https://github.com/aktor-lab/Muse-Glimmer-1.5-30B-Hyperflare) | Blackwell sm_120/sm_121（PRO 6000 / 5090 / 24GB / 16GB） | ⚠ EXL3 3.0–5.0bpw + DFlash2 QAT W4A16_NVFP4 | 每数字带 receipt；1M(ctx≥32GB)、256K(24GB)、128K(16GB)；16GB 档 KV 13.793 GiB |

## DGX Spark / 多卡

| 仓库 | 硬件 | 量化 / 引擎 | 一手实测要点 |
|---|---|---|---|
| [tonyd2wild/Muse-Glimmer-1.5-30B-NVFP4-DGX-Spark](https://github.com/tonyd2wild/Muse-Glimmer-1.5-30B-NVFP4-DGX-Spark) | DGX Spark GB10 121.6GiB | NVFP4 + vLLM + DFlash2 | C1 code 76.7 / prose 54.5 / reasoning 80.4；C32 聚合 code 1,128 / prose 515；C64 1,273 / 763；KV 池 9.6M（可选 17.5M） |
| [floriandewes/Muse-Glimmer-1.5-30B-2DGX-Sparks](https://github.com/floriandewes/Muse-Glimmer-1.5-30B-2DGX-Sparks) | 2× DGX Spark GB10 TP2 | Q4_K + llama.cpp + DFlash2 | TP2+DFlash2 code 68.9–146 / reasoning 76.4–93.1；每卡 7.65 GiB；8K 1,956 prefill |
| [dedene/Muse-Glimmer-1.5-30B-DGX-Spark](https://github.com/dedene/Muse-Glimmer-1.5-30B-DGX-Spark) | DGX Spark GB10 121.6GiB | NVFP4 + SGLang + cuDNN FP4 | 单请求 38–40 tok/s；4 并发 117–138；FP4 FFN prefill 2× llama.cpp；8K 缓存 0.27 s |

## Apple Silicon

| 仓库 | 硬件 | 量化 / 引擎 | 一手实测要点 |
|---|---|---|---|
| [VibeCodyH/glimmer15-16gb-mac](https://github.com/VibeCodyH/glimmer15-16gb-mac) | M2 Pro 16GB（200 GB/s） | ⚠ oQe WLS MLX + QAT DFlash2 | tool 34.0 / reasoning 29.7 / math 27.4 / code 22.1 tok/s；官方 Q4_K GGUF 在此卡仅 0.08 t/s（swap）；零 OOM |
| [atbender/glimmer-1.5-16gb-mac](https://github.com/atbender/glimmer-1.5-16gb-mac) | M1 Mac mini 16GB | ⚠ 选择性 EXL3（12×4bit + 40×3bit）+ Metal | 13 短提示 10.21 tok/s；DFlash2 10.51（基线 4.56）；16K 检索 6.81 |
| [cantkow/muse-glimmer-15-30b-exl3-m5-ultra](https://github.com/cantkow/muse-glimmer-15-30b-exl3-m5-ultra) | M5 Ultra 512GB | ⚠ EXL3 2.5–4.0bpw + NAX DFlash2 | 4bpw spec avg 177.6 / 结构化 344.1；2.5bpw 15.94 GiB plain 50.5 / spec 155.5；prefill 1,412–1,527 |

## AMD

| 仓库 | 硬件 | 量化 / 引擎 | 一手实测要点 |
|---|---|---|---|
| [FeliksMaks/MuseGlimmer-AMD](https://github.com/FeliksMaks/MuseGlimmer-AMD) | RDNA3 gfx1100 / 8060S iGPU | ⚠ Q4_K + llama.cpp Vulkan patches | pp512 854.7（+24.5%）；plain tg128 41.0；DFlash2 warm 90.5；ROCm HIP pp2048 994.2 / DFlash2 92.8 |
| [iamsupersocks/strix-halo-llm-bench](https://github.com/iamsupersocks/strix-halo-llm-bench) | Strix Halo 96GiB Vulkan | Q4_K + patched llama.cpp + MTP n=1 | French bench 47.1 t/s；裸 tg128 34.0；pp512 629 / pp2048 791；n=6 甜点，n=9 Vulkan cliff |
| [franzmoca/muse-glimmer-gufo-extension](https://github.com/franzmoca/muse-glimmer-gufo-extension) | Strix Halo gfx1151 | Q4_K + Gufo | code 15.2→87.3、math→88.8、prose→26.0（DFlash2 前后）；prefill 748 |

> 口径：各仓硬件、提示、KV 精度、并发不同，不可跨行直接比较；聚合吞吐（C4/C8/C32/C80）不是单流速度；⚠️ 衍生/定制权重与引擎单列。
