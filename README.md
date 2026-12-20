# Muse Glimmer 1.5 30B 实测矩阵：量化 × 硬件 × 引擎

![License: Apache-2.0](https://img.shields.io/badge/License-Apache--2.0-blue?style=flat-square) ![Stars](https://img.shields.io/github/stars/lifeidle/muse-glimmer-1.5-30b-benchmarks?style=flat-square) ![Last commit](https://img.shields.io/github/last-commit/lifeidle/muse-glimmer-1.5-30b-benchmarks?style=flat-square) ![65 data rows](https://img.shields.io/badge/65-data%20rows-blue?style=flat-square) ![5 engines](https://img.shields.io/badge/5-engines-purple?style=flat-square) ![9 charts](https://img.shields.io/badge/9-charts-orange?style=flat-square) ![7 quant families](https://img.shields.io/badge/7-quant%20families-green?style=flat-square)

[English](README.en.md) · 简体中文

## 三步选型：先选模型 → 再定引擎和量化 → 看实测

### ① 选模型：量化后还能跑多少分（三仓统一首图）

> 横轴 GGUF 体积、纵轴量化后推测跑分（满血分 × 逐档保真度）；实心圆=量化档、空心圈=满血基准、竖线=24GB 单卡线。

**[▶ 交互选型](assets/unified/local-quant/interactive.html)**：六模型对比 → 点开本模型逐档逐机构保真度，按机构 / 位宽 / 体积 / 保真度筛选选档。下方静态图作离线兜底：

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/unified/local-quant/unified-quant-dark.png">
  <source media="(prefers-color-scheme: light)" srcset="assets/unified/local-quant/unified-quant-light.png">
  <img src="assets/unified/local-quant/unified-quant-light.png" alt="量化后推测跑分：GGUF 体积 × 满血分 × 逐档保真度">
</picture>

> 推测分＝满血分 × 逐档保真度，est 为方向性估算非实测；口径见 [data.json](assets/unified/local-quant/data.json)。

### ② 定引擎和量化档：按你的显存对号入座

> 全部 65 条实测按**显存档位 × 引擎族**铺开，每格是条数与代表速度区间，颜色是引擎族，⚠ 特殊口径（双卡聚合、衍生权重）不进区间。**这张定引擎和量化档**；按档位 / 引擎 / 量化筛选 → [交互式硬件速查](assets/hardware-guide.html)。

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/decision/hardware-map-dark.png">
  <source media="(prefers-color-scheme: light)" srcset="assets/decision/hardware-map.png">
  <img src="assets/decision/hardware-map.png" alt="硬件速查地图：显存档位 × 引擎族 × 速度区间">
</picture>

### ③ 看懂每条实测（三层标签）

> 每条实测打三个标签：**L1 硬件/显存**（装得下什么、带宽多少）× **L2 量化版本**（质量损失与体积）× **L3 引擎驱动**（llama.cpp / vLLM / MLX / muse-inference + DFlash2 / INT8-KV / TP2 / KV 量化）。共 65 条、社区/一手 58 条、官方/机构 7 条；衍生权重（MLX 8-bit oQ8e 重打包）标 ⚠ 并单列，不与官方 QAT 权重混排。组合筛选 → [离线交互矩阵](assets/matrix3d.html)（无需联网）；逐条配置与来源 → [BENCHMARKS](assets/BENCHMARKS.md)。

**🔗 在线四维选型（可直接用）→ [量化选型矩阵 4D](https://models.specul.com/benchmark/matrix4d.html)**：点选基准任务，再按模型 / 显存档位 / 量化族 / 位宽 / 发布方口径逐层收窄。跨口径拼接只判方向，不当实测分引用。

**关键词 / Keywords:** Muse Glimmer 1.5 benchmark, Muse-Glimmer-1.5-30B, Meta 30B local model, DFlash-2, INT4 QAT, NVFP4, GGUF, Unsloth UD v3.1, llama.cpp, vLLM, MLX, muse-inference, RTX 5090, 2x RTX 3090, M5 Pro, 1M context, 量化 速度 对比.

> 本仓记录 Muse Glimmer 1.5 的「量化 × 硬件 × 引擎」公开实测，方法与姊妹仓 `lifeidle/qwen4-35b-a3b-benchmarks`、`lifeidle/mistral-5-nano-nemochonk-95b-benchmarks` 一致，仅主模型不同。每条数据都有来源，完整逐条数据见 [BENCHMARKS.md](assets/BENCHMARKS.md)。

**先看这张：按档位选路线**

| 档位 | 首选路线 | 代表解码速度 | 关键限制 |
| --- | --- | --- | --- |
| **16GB** | llama.cpp Q4_K（Meta INT4 QAT 无损重打包） | 15.7 GB 权重，Unsloth 推荐 17GB+ | 单卡下限，1M KV 需另算 |
| **24GB** | RTX 4090 512K 上下文（INT4 QAT） | 官方 512K 档（1M 需 vision 卸载 CPU） | 权重+1M KV ≈22.1 GiB，余 2.5–3.5 GiB 缓冲 |
| **32GB** | RTX 5090 INT4 + DFlash2 | **271.8** tok/s @128 输入（官方） | 128K 输入仍 182.7 tok/s |
| **32GB NVFP4** | RTX 5090 NVFP4 + DFlash2 | 258.6 tok/s @128（官方） | 仅 Blackwell 原生 |
| **统一内存（Mac）** | M5 Max muse-inference / M5 Pro llama.cpp Q4_K | 55.6（M5 Max 官方）/ 18.23（M5 Pro 一手） | M5 Pro 满 1M KV 占 30.0 GB RSS |
| **多卡（2×3090）** | vLLM INT4 TP2 + DFlash2 | **553** code / 854 聚合 @C16 | 双卡 TP2，非单卡；聚合吞吐不混排 |
| **服务器参考** | A100 / MI300X（官方） | 218.8 / 160.0 tok/s @128 | MI300X 为 AMD 桌面代理 |

**完整明细（按档位分组，档位内按代表速度降序）**

| 档位 | 硬件 | 引擎 | 量化 | 解码 tok/s | 质量 / 条件 | 来源 |
| --- | --- | --- | --- | --- | --- | --- |
| 多卡 | 2× RTX 3090（TP2） | vLLM INT4 | Meta fractional INT4 glimmer_q4 | **553** code / 524 tool / 129 prose | KV 池 1.68M；27/28 通过 | [tonyd2wild](https://github.com/tonyd2wild/Muse-Glimmer-1.5-30B-vLLM-2x-RTX3090) |
| 32GB | RTX 5090 | muse-inference | INT4 QAT + DFlash2 | **271.8 @128 / 182.7 @128K** | 官方单请求峰值 | [Meta 博客](https://research.meta.ai/blog/muse-glimmer-1-5) |
| 32GB | RTX 5090 | muse-inference | NVFP4 QAT + DFlash2 | 258.6 @128 / 162.1 @128K | 官方单请求 | [Meta 博客](https://research.meta.ai/blog/muse-glimmer-1-5) |
| 服务器 | A100 | muse-inference | INT4/NVFP4 + DFlash2 | 218.8 @128 / 114.9 @128K | 数据中心参考 | [Meta 博客](https://research.meta.ai/blog/muse-glimmer-1-5) |
| 多卡 | 2× RTX 3090 | llama.cpp | Q4_K QAT GGUF + DFlash2 | 260 tool / 215 code / 189 reasoning / 88 prose | 1M KV 池；80K 针命中 | [tonyd2wild](https://github.com/tonyd2wild/Muse-Glimmer-1.5-30B-2x-RTX3090) |
| 32GB | RTX 5090 | Unsloth | UD-Q4_K_XL | 170 | 99.90% QAT 权重精确 | [Unsloth](https://unsloth.ai/docs/models/muse-glimmer) |
| 服务器 | AMD MI300X | muse-inference | INT4/NVFP4 + DFlash2 | 160.0 @128 / 81.1 @128K | AMD 桌面代理 | [Meta 博客](https://research.meta.ai/blog/muse-glimmer-1-5) |
| 统一内存 | Apple M5 Max | muse-inference | INT4 QAT + DFlash2 | 55.6 @128 / 45.8 @128K | 每步验证 8 token | [Meta 博客](https://research.meta.ai/blog/muse-glimmer-1-5) |
| 统一内存 | Apple M5 Pro 64GB | llama.cpp | Q4_K（Meta GGUF） | 18.23 @512 / 12.80 @128K | 50/50 质量套件；满 1M KV | [pratikgx](https://huggingface.co/datasets/pratikgx/muse-glimmer-15-30b-m5-pro-mac-mini-bench) |
| 统一内存 | Apple M5 Pro 64GB | MLX | MLX 4-bit（QAD INT4） | 14.97 @512 / 12.07 @128K | 50/50；1M KV 28.85 GB | [pratikgx](https://huggingface.co/datasets/pratikgx/muse-glimmer-15-30b-m5-pro-mac-mini-bench) |
| 统一内存 | Apple M5 Pro 64GB | MLX | ⚠️ MLX 8-bit oQ8e | 9.83 @512 / 8.61 @128K | 50/50；prefill 最快 398 @16K | [pratikgx](https://huggingface.co/datasets/pratikgx/muse-glimmer-15-30b-m5-pro-mac-mini-bench) |
| 官方基准 | 服务端 | vLLM / SGLang | BF16 原权重 | —（质量分） | AA 指数 34；DeepSWE 74.1 | [Meta 模型卡](https://huggingface.co/meta-models/Muse-Glimmer-1.5-30B) |

> 地图里的区间是代表值，不是同一基准；⚠️ 衍生权重与 2×3090 聚合吞吐不进单流区间。各来源提示词 / KV 精度 / 并发 / 上下文不同，严格对比见 [BENCHMARKS](assets/BENCHMARKS.md)。

> 🤝 **社区实测**：Meta 官方吞吐表、Unsloth 官方量化保真度、pratikgx 的 M5 Pro 三构建数据集、tonyd2wild 的两套 2×3090 配方均已收录。**欢迎提 Issue / Pull 分享你的实测**，署名与原始数据会一起收录进这张表。

## TL;DR

- **32GB 单卡选 RTX 5090 INT4 + DFlash2**：官方 271.8 tok/s @128 输入，128K 输入仍有 182.7（[Meta 博客](https://research.meta.ai/blog/muse-glimmer-1-5)）。
- **DFlash-2 收益看场景**：草稿接受 code 45–51% / tool 57–61% / prose 仅 12–14%，code 从 88 提到 215 靠的是代码类高重复（[tonyd2wild](https://github.com/tonyd2wild/Muse-Glimmer-1.5-30B-2x-RTX3090)）。
- **1M 上下文的关键是 KV 量化**：13 个全局层用 q4_1，1M KV 仅 4.06 GiB（f16 为 13.0 GiB），两张 3090 装得下（[tonyd2wild](https://github.com/tonyd2wild/Muse-Glimmer-1.5-30B-2x-RTX3090)）。
- **Mac 上 llama.cpp Q4_K 最快**：M5 Pro 64GB 18.23 tok/s @512，三构建（llama.cpp / MLX 4-bit / MLX 8-bit）都跑满 1M KV 且质量套件 50/50（[pratikgx](https://huggingface.co/datasets/pratikgx/muse-glimmer-15-30b-m5-pro-mac-mini-bench)）。
- **Unsloth UD-Q4_K_XL 170 tok/s @RTX 5090**：15.69 GB，99.90% 权重精确匹配 Meta QAT checkpoint；UD 13 档 Top-1 88.87–98.60%（[Unsloth](https://unsloth.ai/docs/models/muse-glimmer)）。
- **官方 AA 智能指数 34 / DeepSWE 74.1**：17 项评测 15 项最优；每任务输出 66.2K token，比 Qwen4-35B-A3B（205.1K）省 68%（[Meta 模型卡](https://huggingface.co/meta-models/Muse-Glimmer-1.5-30B)）。
- **Apache 2.0**：权重与推理引擎 muse-inference 均开源，可商用。
- **社区一手实测覆盖 7 类平台**（65 条，2026-12-19 两轮收录）：NVIDIA / Apple / AMD / Intel Arc / 昇腾 NPU / 服务器卡。代表值：RTX 5090 NVFP4 满 1M 341–376 tok/s（[mxfp0](https://github.com/mxfp0/Muse-Glimmer-1.5-30B-NVFP4-RTX-5090)）、RTX PRO 6000 单流 171.9（[thehenrylabsdev](https://github.com/thehenrylabsdev/muse-glimmer-1.5-benchmark)）、V100 16GB 单卡满血 DFlash 331（[VoltaXceed](https://github.com/wjsghk7664/VoltaXceed-Dense)）、Intel Arc B65 DFlash 85.8（[xe-serve](https://github.com/SergiioB/xe-serve/issues/209)）、昇腾 950 NPU MXFP8+DFlash 258.8（[SGLang](https://github.com/sgl-project/sglang/issues/59629)）、M2 Pro 16GB 22–34（[VibeCodyH](https://github.com/VibeCodyH/glimmer15-16gb-mac)）——详见 [第一轮](assets/community/github-2026-12-19/README.md) / [第二轮](assets/community/github-2026-12-19b/README.md) 社区档案。

**常见叫法 / Aliases**（便于搜索）：

| 写法 | 说明 |
| --- | --- |
| `Muse-Glimmer-1.5-30B` | 官方 Hugging Face 仓库名（BF16 全精度） |
| `Muse Glimmer 1.5` | 官方产品名（Meta Superintelligence Labs） |
| `Muse-Glimmer-1.5-30B-GGUF` | 官方 GGUF（INT4 Q4_K + mmproj + DFlash-2 drafter） |
| `Muse-Glimmer-1.5-30B-NVFP4` | 官方 NVFP4 QAT（Blackwell） |
| `Muse-Glimmer-1.5-30B-INT4` | 官方 INT4 QAT（引擎作者用，非直接加载） |

### 关键图表：作者与社区实测

各档精度代价见第 2 节；跨模型质量对比见上方全景图与 [选型对决器](assets/decision.html)。以下 8 张图与姊妹仓的图表排布一致，数据全部来自本仓收录的 Meta 官方 / Unsloth / pratikgx / tonyd2wild 一手来源。

**1) 并发吞吐 vs 单请求速度**

<picture><source media="(prefers-color-scheme: dark)" srcset="assets/author/dark/concurrency.svg"><img src="assets/author/concurrency.svg" alt="并发吞吐 vs 单请求速度"></picture>

**2) 按场景解码速度**

<picture><source media="(prefers-color-scheme: dark)" srcset="assets/author/dark/decode-by-scenario.svg"><img src="assets/author/decode-by-scenario.svg" alt="按场景解码速度"></picture>

**3) 引擎选择**

<picture><source media="(prefers-color-scheme: dark)" srcset="assets/author/dark/engine-decision.svg"><img src="assets/author/engine-decision.svg" alt="引擎选择"></picture>

**4) DFlash-2 投机解码开关**

<picture><source media="(prefers-color-scheme: dark)" srcset="assets/author/dark/mtp-on-off.svg"><img src="assets/author/mtp-on-off.svg" alt="DFlash-2 投机解码"></picture>

**5) 按长度预填充**

<picture><source media="(prefers-color-scheme: dark)" srcset="assets/author/dark/prefill-by-length.svg"><img src="assets/author/prefill-by-length.svg" alt="按长度预填充"></picture>

**6) 公开基准对比**

<picture><source media="(prefers-color-scheme: dark)" srcset="assets/author/dark/public-benchmark-comparison.svg"><img src="assets/author/public-benchmark-comparison.svg" alt="公开基准对比"></picture>

**7) 量化精度 vs 显存**

<picture><source media="(prefers-color-scheme: dark)" srcset="assets/author/dark/quant-accuracy-vram.svg"><img src="assets/author/quant-accuracy-vram.svg" alt="量化精度 vs 显存"></picture>

**8) 显存占用**

<picture><source media="(prefers-color-scheme: dark)" srcset="assets/author/dark/vram-budget.svg"><img src="assets/author/vram-budget.svg" alt="显存占用"></picture>

> 模型：Muse Glimmer 1.5（2026-12-18 开源，Apache 2.0）
> 架构：29.6B 稠密（含 ~1.8B ViT-G/14 感知编码器），52 层，GQA 32Q/2KV，3:1 局部/全局注意力，原生 1M+ 上下文，文本/图像/视频输入
> 本仓库收集公开来源的实测：量化档位、硬件、引擎三维交叉下的速度与质量。完整数据与来源见 [BENCHMARKS.md](assets/BENCHMARKS.md)。

## 1. 先说 24GB 怎么选

24GB 卡（RTX 4090 / RX 7900 XTX / Arc Pro B60）是官方明确列出的消费档：**权重 + 1M KV ≈ 22.1 GiB（INT4 QAT），另需 2.5–3.5 GiB 计算/激活缓冲**。官方注明 24 GiB 卡可跑 512K 上下文；要上 1M 需把视觉编码器卸载到 CPU（[Meta 博客](https://research.meta.ai/blog/muse-glimmer-1-5)）。

| 用途 | 推荐量化 | 权重驻留 | 实测解码 | 精度 |
| --- | --- | ---: | ---: | --- |
| 32GB 主力 | INT4 QAT + DFlash2 | ~22.1 GiB（含 1M KV） | 271.8 tok/s @128（官方） | 官方 16 项基准平均下降 2.0% |
| 32GB Blackwell | NVFP4 QAT + DFlash2 | ~21.8 GiB（含 1M KV） | 258.6 tok/s @128（官方） | 平均下降 1.3% |
| 24GB 单卡 | INT4 GGUF Q4_K | 15.7 GB 权重 | 512K 上下文（官方档） | Q4_K 是 Meta QAT 权重无损重打包 |
| 16GB 起步 | Unsloth UD-Q4_K_XL | 15.69 GB | 170 tok/s @RTX 5090 | 99.90% QAT 权重精确 |
| 多卡 1M | Q4_K GGUF，global KV q4_1 | 19,964+17,258 MiB（2×3090） | tool 260 / code 215 tok/s | 80K 针命中；固定质量套件通过 |
| 无损参考 | BF16 | 59.6 GB + 草稿 5.5 GB | —（质量参考） | 原始权重 |

关键点：这张卡的瓶颈是**KV 精度**和 **DFlash-2 草稿接受率**，不是下载体积。13 个全局层用 q4_1 KV，1M 从 13.0 GiB 降到 4.06 GiB；39 个滑窗层只留 2048 窗口。

### 硬件档位速查

| 显存 / 内存 | 可用量化 | 实测参考 | 说明 |
| --- | --- | --- | --- |
| 16GB+ | UD-Q4_K_XL / Q4_K | 170（Unsloth 5090）/ 15.7 GB 权重 | 官方推荐 17GB+ |
| 24GB | INT4 QAT（512K） | RTX 4090 / RX 7900 XTX / Arc Pro B60 | 1M 需 vision CPU 卸载 |
| 32GB | INT4 / NVFP4 + DFlash2 | RTX 5090 271.8 / 258.6（官方） | 1M 上下文满配 |
| 统一内存 64GB | llama.cpp Q4_K / MLX 4-bit | M5 Pro 18.23 / 14.97 | 满 1M KV 占 30.0 / 28.9 GB |
| 多卡 2×24GB | vLLM INT4 TP2 / llama.cpp Q4_K | 553 code / 260 tool | 聚合 854 @C16，不与单流混排 |
| 服务器 | A100 / MI300X（官方） | 218.8 / 160.0 @128 | H100 / PRO 6000 / B300 见官方表 |

## 2. 量化保真度：Unsloth UD v3.1 与官方 QAT

协议：Unsloth 用约 695K tokens / 10 任务域（Wikipedia、chat、code、math、中/日/法、多语网页、多语 chat、32K 长上下文），逐档 Top-1 一致率与 KLD，参考对象为 **BF16 GGUF**（[Unsloth 官方文档](https://unsloth.ai/docs/models/muse-glimmer)）。

| 量化 | 磁盘体积 | Avg Top-1 ↑ | Avg KLD ↓ |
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

结论：**UD-IQ4_XS（15.68 GB / 94.86%）是 BF16 曲线 16GB 档甜点**；UD-Q5_K_M 起 Top-1 超 96%。**重要口径**：UD-Q4_K_XL 与 NVFP4 是 Meta QAT 权重（与 BF16 是不同的模型），Unsloth 明确不放在 BF16 曲线上——它们要与自身 QAT 精确参考比：

| QAT 量化 | 磁盘 | vs QAT checkpoint 权重精确率 | mean KLD（llama.cpp） |
| --- | ---: | ---: | ---: |
| Unsloth UD-Q4_K_XL | 15.69 GB | 99.90% | 0.01330 |
| Meta 自带 INT4 Q4_K | 15.69 GB | 96.59% | 0.01348 |
| 朴素重量化 Q4_K | 15.69 GB | 5.97% | 0.08135 |

官方口径：INT4 在 16 项基准上平均精度下降 **2.0%**，NVFP4 下降 **1.3%**（[Meta 模型卡](https://huggingface.co/meta-models/Muse-Glimmer-1.5-30B)）。

### 更多量化图表

逐档保真度见 [Unsloth 官方文档](https://unsloth.ai/docs/models/muse-glimmer)；原始表格照录见 [`assets/community/unsloth/README.md`](assets/community/unsloth/README.md)。

## 3. 速度：DFlash-2 与 1M KV

**DFlash-2 投机解码**（tonyd2wild，2×RTX 3090，Q4_K QAT GGUF，草稿接受按位置 75%→8%，平均 3.8 token/step，单流解码 tok/s）：

| 场景 | 解码 tok/s | 草稿接受率 |
| --- | ---: | --- |
| Tool call | 259–260 | 57–61% |
| Code | 215–231 | 45–51% |
| Reasoning (high) | 189 | 34–38% |
| Prose | 88 | 12–14% |

接受率随位置下降（pos1 75% → pos15 8%）；**重复度高的任务收益大，自由写作几乎无收益**。另一套 2×3090 llama.cpp 配方的 3 流聚合 code 达 320 tok/s，但每流降到 134——聚合吞吐不是单流速度。

**1M KV 的关键**（同一配方）：13 个全局层（第 3,7,…,51 层）用 `q4_1` KV，39 个滑窗层用 f16 环；1M 全局 KV 从 f16 的 13.0 GiB 降到 **4.06 GiB**，滑窗环约 0.63 GiB。启动加 `-ctk q4_1 -ctv q4_1 --cache-type-k-swa f16 --cache-type-v-swa f16`（[llama.cpp PR #35154](https://github.com/ggml-org/llama.cpp/pull/35154)）。

**M5 Pro 三构建横评**（pratikgx，64GB 统一内存，全部满 1M KV，temp 0，reasoning low，256 gen）：

| 构建 | @512 | @128K | prefill @16K | TTFT @128K | 1M 内存 |
| --- | ---: | ---: | ---: | ---: | ---: |
| llama.cpp 4-bit Q4_K | **18.23** | 12.80 | 321.96 | 559.61 s | 30.029 GB |
| MLX 4-bit (QAD INT4) | 14.97 | 12.07 | 285.36 | 567.74 s | 28.851 GB |
| ⚠️ MLX 8-bit oQ8e | 9.83 | 8.61 | **398.12** | **393.49 s** | 43.651 GB |

三构建固定质量套件 v1 均为 **50/50**（math 20/20、code 10/10、IF 10/10、tool 5/5、32K 针 5/5）——8-bit 未带来质量提升，只换来更快的 prefill 和更早的首 token。

### 按你的硬件找方案（一手实测）

> 每行是一条**同机同配置**的实测路线：硬件 → 引擎 → 量化/精度 → 关键参数 → 结果。数字不可跨行直接比较，但可以按硬件对号入座后照参数复现；完整条件见 [BENCHMARKS 第 1 节](assets/BENCHMARKS.md#1-矩阵总览)。

| 你的硬件 | 引擎 | 量化 / 精度 | 关键参数与方法 | 实测结果 | 适用 |
| --- | --- | --- | --- | --- | --- |
| RTX 5090 32GB | muse-inference | INT4 QAT + DFlash2 | batch=1，128 tok 输入 | 271.8 tok/s（官方） | 单卡最快 |
| RTX 5090 32GB | muse-inference | NVFP4 QAT + DFlash2 | batch=1 | 258.6 tok/s（官方） | Blackwell |
| 2×RTX 3090 24GB | vLLM INT4 | fractional_q4 W4A8 + INT8 KV | TP2，DFlash2 15 drafts | 553 code / 854 聚合 | 服务化 |
| 2×RTX 3090 24GB | llama.cpp | Q4_K GGUF + q4_1 KV | 1M 统一 KV 池，8 slots | 260 tool / 215 code | GGUF 路线 |
| M5 Pro 64GB | llama.cpp | Q4_K | 1M KV，temp 0 | 18.23 @512 | Mac 生成最快 |
| M5 Pro 64GB | MLX | 8-bit oQ8e | 1M KV | 398 prefill @16K | 长文档首 token |
| RTX 5090 | Unsloth | UD-Q4_K_XL | 15.69 GB | 170 tok/s | 量化质量 |

**调参三条铁律**：① INT4/NVFP4 是 QAT 权重，别从 BF16 朴素重量化（KLD 差 6 倍）；② KV 用 q4_1 全局 + f16 滑窗，1M 才装得下；③ 引擎分工：**vLLM 服务化最快，llama.cpp GGUF 最通用，muse-inference 官方参考，MLX 适合 Mac**。

## 4. 量化格式可换档（mix & match）

Muse Glimmer 1.5 的权重有 5 种官方发布格式（[GETTING_STARTED.md](https://huggingface.co/meta-models/Muse-Glimmer-1.5-30B/blob/main/GETTING_STARTED.md)）：**BF16**（59.6 GB + 5.5 GB 草稿）、**GGUF INT4 Q4_K**（17.4 GB + 1.9 GB mmproj + drafter，推荐 llama.cpp）、**NVFP4**（17.4 GB + 1.9 GB，SGLang/vLLM on Blackwell）、**INT4 packed**（16.0 GB + 1.8 GB，引擎作者/自定义转换）、**ExecuTorch**（muse-inference）。DFlash-2 drafter 四种精度（INT4/NVFP4/Q8_0/BF16）验收率 24.1–24.8%，可任意搭配。

视觉编码器（~1.8B ViT-G/14）是 PTQ 混合精度包，GGUF 里是 `Q4_1`/`Q8_0`；24GB 上要跑 1M 可把视觉编码器卸载到 CPU——多张 24GB 卡则靠 q4_1 KV 直接装下。

## 5. 其他格式

- **Unsloth UD v3.1 GGUF**：13 档 BF16 基准曲线 + QAT 精确转换分析（UD-Q4_K_XL 99.90% 精确），详见第 2 节。
- **MLX / oQ8e**：Mac 路线，8-bit 重打包 prefill 最快但生成最慢（pratikgx 三构建）。
- **muse-inference**：Meta 官方引擎（PyTorch + ExecuTorch + Helion），`uv pip install muse-inference && muse-inference pull glimmer_1_5 && muse-inference serve`。

## 6. 24GB 还能跑的其他量化来源

除官方权重外，2026-12-19 又查到这些来源，按可靠度排序：

| 来源 | 档位 | 体积 | 可行性 | 备注 |
| --- | --- | --- | --- | --- |
| [Meta GGUF 官方](https://huggingface.co/meta-models/Muse-Glimmer-1.5-30B-GGUF) | INT4 Q4_K + mmproj + drafter | 17.4+1.9 GB | 24GB 512K / 32GB 1M | 官方推荐 llama.cpp 路线 |
| [Unsloth UD](https://unsloth.ai/docs/models/muse-glimmer) | UD-IQ2_XXS → Q8_0 + UD-Q4_K_XL | 10.74–29.61 GB | 12–32 GB 各档 | 逐档保真度表；QAT 精确转换 |
| [tonyd2wild vLLM](https://github.com/tonyd2wild/Muse-Glimmer-1.5-30B-vLLM-2x-RTX3090) | fractional INT4 glimmer_q4 | — | 2×3090 | 553 tok/s code，27/28 通过 |
| [tonyd2wild llama.cpp](https://github.com/tonyd2wild/Muse-Glimmer-1.5-30B-2x-RTX3090) | Q4_K GGUF + q4_1 KV | 19.2 GB 全套 | 2×3090 1M | 80K 针命中 |
| [pratikgx 数据集](https://huggingface.co/datasets/pratikgx/muse-glimmer-15-30b-m5-pro-mac-mini-bench) | Q4_K / MLX 4-bit / 8-bit | 15.7–33.4 GB | M5 Pro 64GB | 三构建 50/50，原始数据全公开 |

结论：
- 想“能跑且最快”：**RTX 5090 INT4 + DFlash2**（271.8 tok/s @128，官方）。
- 想“服务化多并发”：**vLLM INT4 TP2**（553 code 单流 / 854 聚合 @C16）。
- 想“量化质量有据”：**Unsloth UD-Q4_K_XL**（15.69 GB / 99.90% QAT 权重精确 / 170 tok/s）。
- 注意 License：Apache-2.0，权重与引擎均可商用。

## 7. 启动示例（llama.cpp）

官方 GGUF + DFlash-2 drafter，llama.cpp 需 b10355+（支持 `muse-glimmer` 架构）与 PR #35153/#35154（视频 + 混合 SWA KV）：

```bash
# 思考模式（写代码 / Agent 推荐）
llama-server \
  -m Muse-Glimmer-1.5-30B-INT4-Q4_K.gguf \
  --mmproj mmproj-Muse-Glimmer-1.5-30B-INT4.gguf --image-max-tokens 4096 \
  --model-draft dflash-Muse-Glimmer-1.5-30B-INT4-Q4_K.gguf \
  --spec-type draft-dflash --spec-draft-n-max 15 -ngld 999 \
  -ngl 999 -fa on -c 65536 \
  --temp 1.0 --top-p 0.95 --top-k 64
```

```bash
# 1M 上下文 + 4-bit 全局 KV（24GB 多卡 / 大内存）
llama-server \
  -m Muse-Glimmer-1.5-30B-INT4-Q4_K.gguf \
  --model-draft dflash-Muse-Glimmer-1.5-30B-INT4-Q4_K.gguf \
  --spec-type draft-dflash --spec-draft-n-max 15 \
  -ctk q4_1 -ctv q4_1 --cache-type-k-swa f16 --cache-type-v-swa f16 \
  -ngl 999 -fa on -c 1048576 --split-mode layer --temp 1.0 --top-p 0.95 --top-k 64
```

一键脚本：[`run-24gb.sh`](assets/run-24gb.sh) / [`run-24gb.ps1`](assets/run-24gb.ps1)，参数可用环境变量覆盖。实测请按 [`benchmarks-README.md`](assets/benchmarks-README.md) 的表格追加一行。

坑位提醒：
- CUDA 编译需把 `q4_1-q4_1` 加进 `-DGGML_CUDA_FA_QUANTS`；视频输入需 `ffmpeg`/`ffprobe` 在 PATH。
- `reasoning_effort` 只能设 `low/medium/high/xhigh`，大小写敏感（`"LOW"` 返回 500），默认 xhigh；`max_tokens` 要给 reasoning 留预算。
- QAT 权重别从 BF16 朴素重量化到小 group size——会重新舍入训练网格，PPL 退化约 3%。
- 24GB 单卡 1M 需把视觉编码器卸载到 CPU；只有 512K 能全在卡上。

## 8. 常见问题 / FAQ

**Q：INT4 和 NVFP4 选哪个？**
A：Blackwell（RTX 50 系）选 NVFP4（原生 Tensor Core，平均精度损失 1.3%）；Apple/pre-Blackwell NVIDIA/AMD/Intel/CPU 选 INT4（INT8 加速，损失 2.0%）。两者权重+1M KV 分别约 21.8 / 22.1 GiB。

**Q：DFlash-2 为什么有时快有时没用？**
A：草稿接受率决定收益——code/tool 50–60% 接受能到 215–260 tok/s，自由 prose 只有 12–14% 接受（88→约 100）。M5 Pro 随机词提示只有 10–21% 接受，但真实视觉核查题 56/75 接受能到 71.85 tok/s。

**Q：Unsloth UD-Q4_K_XL 和 UD-IQ4_XS 都是 4-bit，为什么分开？**
A：UD-IQ4_XS 从 BF16 量化、参考 BF16 曲线（94.86% Top-1）；UD-Q4_K_XL 从 Meta QAT checkpoint 直转、参考 QAT checkpoint（99.90% 权重精确）——两个不同模型，Unsloth 明确不放同一条曲线。

**Q：M5 Pro 上 llama.cpp / MLX / 8-bit 选哪个？**
A：生成速度选 llama.cpp Q4_K（18.23）；长文档首 token 选 MLX 8-bit（TTFT 393 s vs 4-bit 568 s）；三构建质量套件都 50/50，质量无差别。

**Q：能用商业用途吗？**
A：Apache-2.0，权重与 muse-inference 引擎均可商用。

## 9. 更新记录 / Changelog

- 2026-12-19：初版。13 条实测 / 5 引擎，全部逐条溯源到 Meta 官方博客/模型卡/GETTING_STARTED、Unsloth 官方文档、pratikgx 一手数据集、tonyd2wild 两套 GitHub 配方。
- 2026-12-19：结构与姊妹仓 `qwen4-35b-a3b-benchmarks`、`mistral-5-nano-nemochonk-95b-benchmarks` 对齐——10 节 README、8 张 author 图（明暗）、4 个社区档案、启动脚本、实测模板、双语交接/项目总结；全景/硬件速查/速度/对决器齐全。
- 2026-12-19：全景图用 Unsloth UD 13 档 Top-1 曲线 + Meta 官方 5 模型同协议表复算 index；QAT 权重（INT4/NVFP4）用菱形标 ⚠ 不与 BF16 曲线混比。

## 10. 数据来源

- 项目文档：[项目总结](assets/PROJECT_SUMMARY.md) · [AI 交接文档](assets/HANDOFF.md)
- [Meta 官方模型卡](https://huggingface.co/meta-models/Muse-Glimmer-1.5-30B)（架构、基准表、AA 指数、量化方案、Artifacts）
- [Meta 官方博客](https://research.meta.ai/blog/muse-glimmer-1-5)（5 设备 × 6 长度的 prefill/decode 表、量化对比、硬件档位）
- [GETTING_STARTED.md](https://huggingface.co/meta-models/Muse-Glimmer-1.5-30B/blob/main/GETTING_STARTED.md)（8 个仓库、引擎命令、采样参数）
- [Unsloth 官方文档](https://unsloth.ai/docs/models/muse-glimmer)（UD v3.1 13 档 Top-1/KLD、INT4 QAT 分析、drafter 精度）
- [pratikgx 一手数据集](https://huggingface.co/datasets/pratikgx/muse-glimmer-15-30b-m5-pro-mac-mini-bench)（M5 Pro 三构建原始数据）
- [tonyd2wild vLLM 配方](https://github.com/tonyd2wild/Muse-Glimmer-1.5-30B-vLLM-2x-RTX3090) · [llama.cpp 配方](https://github.com/tonyd2wild/Muse-Glimmer-1.5-30B-2x-RTX3090)
- 社区档案逐项照录与 caveat：`assets/community/meta-official/` · `assets/community/unsloth/` · `assets/community/pratikgx-apple/` · `assets/community/tonyd2wild-3090/` · `assets/community/github-2026-12-19/` · `assets/community/github-2026-12-19b/`

- 2026-12-19：首图改为三仓共用的「本地量化选型统一基线」（X=GGUF 体积、Y=AA 综合分归一 × 逐档 Top-1 推测跑分，六模型同尺）；新增 19 条 GitHub 社区一手实测（RTX 4090/3090/5090M/V100、DGX Spark 单/双卡、M2 Pro/M1 mini/M5 Ultra、RDNA3/Strix Halo），矩阵 13→32 条。
- 2026-12-19（深夜）：二轮多关键词深挖 GitHub repo/issue/PR + Hugging Face，新增 18 条一手实测——**首次覆盖 Intel Arc（B65/B70）与昇腾 Ascend 950 NPU 平台**，并补 RTX PRO 6000/5000、5090 NVFP4 满 1M、V100 16GB 单卡满血、2×/4×3090 Full BF16、M5 Ultra Helion 等新配置；首图算法同步姊妹仓最新口径（AA 六项分项几何平均）；首屏精简为「一图一说明」三步选型、移除与首图重复的选型全景图。矩阵 32→50 条。
- 2026-12-20：三轮 `pushed:>=12-19` 补扫，新增 15 条一手实测——**首次覆盖 Google TPU v6e-1**，并补 Intel Arc B70 SYCL、CMP 170HX、AMD 8060S/Strix Halo、Windows glimmer-turbo、Mac oMLX/Pulsar、DGX Spark 多会话、2×3090 NVFP4 等；仓库 About（description/topics/homepage）全面改为 Muse Glimmer 1.5 模型与搜索关键词，清除原 27B 遗留。矩阵 50→65 条。
- 2026-12-20：新增交互式首图 `assets/unified/local-quant/interactive.html`（三仓共用一套、各自内嵌本仓数据）——视图①六模型量化对比，点本仓主模型圆点进视图②逐档逐机构保真度选档，可按机构/位宽/体积/保真度筛选、选档表可排序；不同机构只比相对满血保持率。首页首图区文字再精简，静态图降为离线兜底。

> 数据核对时间：2026-12-19。引擎和量化档更新很快，引用数字请以链接原文为准。⚠️ 峰值（短提示 + 投机解码）不等于常规解码速度；聚合吞吐（多并发）不与单流混排；不同机构的保真度参考对象不同（BF16 vs QAT checkpoint），不可横比。
