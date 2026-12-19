# Unsloth 官方量化数据（照录）

来源：[Unsloth Docs — Muse Glimmer 1.5](https://unsloth.ai/docs/models/muse-glimmer)（Last updated December 19, 2026）。全部数字原文照录。

## UD v3.1 GGUF 逐档保真度（vs BF16 GGUF，~695K tokens / 10 任务域）

任务域：Wikipedia、chat、code、math、Chinese、Japanese、French、multilingual web text、multilingual chat、32K long context。Averages 为 10 域等权平均；multilingual top-1 为中/日/法/多语网页/多语 chat 的均值。

| Quant | Disk | Avg top-1 | Avg KLD | Code top-1 | Math top-1 | Multilingual top-1 | 32K top-1 |
|---|---:|---:|---:|---:|---:|---:|---:|
| UD-IQ2_XXS | 10.74 GB | 88.87% | 0.1085 | 92.78% | 94.79% | 86.97% | 86.79% |
| UD-IQ2_XS | 11.51 GB | 90.41% | 0.0835 | 93.84% | 95.62% | 88.80% | 88.19% |
| UD-IQ2_M | 12.25 GB | 91.03% | 0.0749 | 93.99% | 95.98% | 89.55% | 88.94% |
| UD-Q2_K_XL | 12.44 GB | 91.30% | 0.0711 | 94.32% | 95.99% | 89.92% | 89.00% |
| UD-IQ3_XXS | 13.12 GB | 92.35% | 0.0566 | 95.23% | 96.36% | 91.23% | 89.89% |
| UD-IQ3_M | 13.35 GB | 92.52% | 0.0545 | 95.30% | 96.36% | 91.43% | 90.05% |
| UD-Q3_K_XL | 14.12 GB | 93.35% | 0.0454 | 95.74% | 97.01% | 92.36% | 90.91% |
| UD-IQ4_XS | 15.68 GB | 94.86% | 0.0312 | 96.78% | 97.86% | 94.10% | 92.41% |
| UD-Q5_K_M | 19.19 GB | 96.96% | 0.0142 | 98.08% | 98.59% | 96.64% | 95.01% |
| UD-Q5_K_L | 19.77 GB | 97.14% | 0.0129 | 98.23% | 98.73% | 96.82% | 95.31% |
| UD-Q5_K_XL | 21.78 GB | 97.49% | 0.0105 | 98.40% | 98.96% | 97.18% | 95.90% |
| UD-Q6_K_XL | 26.25 GB | 98.33% | 0.0066 | 98.99% | 99.22% | 98.20% | 96.75% |
| Q8_0 | 29.61 GB | 98.60% | 0.0054 | 99.20% | 99.25% | 98.51% | 97.14% |

128K top-1：UD-IQ2_XXS 93.85% → UD-IQ4_XS 96.77% → UD-Q6_K_XL / Q8_0 98.74%。

> ⚠️ **UD-Q4_K_XL 与 NVFP4 不在这条曲线上**：它们从 Meta QAT checkpoint 直转，是与 BF16 不同的模型，Unsloth 用其自身 QAT 精确参考单独评估（见下表）。

## INT4 QAT 转换分析（vs 精确 QAT checkpoint）

| 指标 | Unsloth UD-Q4_K_XL | Meta INT4 Q4_K | Naive Q4_K |
|---|---:|---:|---:|
| Disk size | 15.69 GB | 15.69 GB | 15.69 GB |
| Weights matching QAT checkpoint | **99.90%** | 96.59% | 5.97% |
| Mean KLD (weights only) | 0.00231 | 0.00247 | — |
| 99% KLD (weights only) | 0.0335 | 0.0398 | — |
| 99.9% KLD (weights only) | 0.378 | 0.431 | — |
| Top-1 % (weights only) | 99.31 | 99.29 | — |
| Mean KLD (llama.cpp) | **0.01330** | 0.01348 | 0.08135 |
| 99.9% KLD (llama.cpp) | 1.52 | 1.69 | 3.51 |

> 参考是 QAT checkpoint 的精确 BF16 反量化（非原始 BF16 模型，QAT 权重是不同模型）。文本：27 chunks × 4,096 tokens（Wikipedia + chat）。llama.cpp 的 INT8 激活量化给每个 Q4_K 增加约 0.011 mean KLD。

## DFlash-2 drafter 精度

| Drafter | File | Size | vs Meta checkpoint | Draft acceptance |
|---|---|---:|---|---:|
| INT4 (default) | dflash-...-Q4_K_M.gguf | 1.88 GB | 99.92% exact | 24.1% |
| NVFP4 | dflash/dflash-...-NVFP4.gguf | 1.88 GB | Exact | 24.8% |
| Q8_0 | dflash/dflash-...-Q8_0.gguf | 2.96 GB | 8-bit | 24.5% |
| BF16 | dflash/dflash-...-BF16.gguf | 5.56 GB | Exact | 24.4% |

> 四种 drafter 在 Q8_0 / INT4 / NVFP4 主模型上验收率均 24.1–24.8%，可任意混搭。

## 硬件需求 / KV

| 量化 | 文件大小 | 推荐 RAM/VRAM |
|---|---:|---|
| UD-IQ2_XXS | 10.74 GB | 12 GB+ |
| UD-Q4_K_XL | 15.69 GB | 17 GB+ |
| NVFP4 | 16.36 GB | 17 GB+ |
| Q8_0 | 29.61 GB | 32 GB+ |
| BF16 | 55.73 GB | 58 GB+ |

1M KV 全注意力层（13 层）估计约 13 GiB @FP16，128K 约 1.6 GiB；13 层 × 2 KV heads × 128 values × 2 (K/V) × 2 bytes = 13 KiB/token。RTX 5090 UD-Q4_K_XL 官方实测 170 tok/s。
