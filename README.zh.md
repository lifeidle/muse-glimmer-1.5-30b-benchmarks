# Muse Glimmer 1.5 30B 实测矩阵：量化 × 硬件 × 引擎

![License: Apache-2.0](https://img.shields.io/badge/License-Apache--2.0-blue?style=flat-square) ![Stars](https://img.shields.io/github/stars/lifeidle/muse-glimmer-1.5-30b-benchmarks?style=flat-square) ![Last commit](https://img.shields.io/github/last-commit/lifeidle/muse-glimmer-1.5-30b-benchmarks?style=flat-square) ![65 data rows](https://img.shields.io/badge/75-data%20rows-blue?style=flat-square) ![5 engines](https://img.shields.io/badge/10-engines-purple?style=flat-square) ![9 charts](https://img.shields.io/badge/9-charts-orange?style=flat-square) ![7 quant families](https://img.shields.io/badge/12-quant%20families-green?style=flat-square)

[English](README.md) · 简体中文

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

> 全部 75 条实测按**显存档位 × 引擎族**铺开，每格是条数与代表速度区间，颜色是引擎族，⚠ 特殊口径（双卡聚合、衍生权重）不进区间。**这张定引擎和量化档**；按档位 / 引擎 / 量化筛选 → [交互式硬件速查](assets/hardware-guide.html)。

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/decision/hardware-map-dark.png">
  <source media="(prefers-color-scheme: light)" srcset="assets/decision/hardware-map.png">
  <img src="assets/decision/hardware-map.png" alt="硬件速查地图：显存档位 × 引擎族 × 速度区间">
</picture>

### ③ 看懂每条实测（三层标签）

> 每条实测打三个标签：**L1 硬件/显存**（装得下什么、带宽多少）× **L2 量化版本**（质量损失与体积）× **L3 引擎驱动**（llama.cpp / vLLM / MLX / muse-inference + DFlash2 / INT8-KV / TP2 / KV 量化）。共 75 条、社区/一手 68 条、官方/机构 7 条；衍生权重（MLX 8-bit oQ8e 重打包）标 ⚠ 并单列，不与官方 QAT 权重混排。组合筛选 → [离线交互矩阵](assets/matrix3d.html)（无需联网）；逐条配置与来源 → [BENCHMARKS](assets/BENCHMARKS.md)。

**🔗 在线四维选型（可直接用）→ [量化选型矩阵 4D](https://models.specul.com/benchmark/matrix4d.html)**：点选基准任务，再按模型 / 显存档位 / 量化族 / 位宽 / 发布方口径逐层收窄。跨口径拼接只判方向，不当实测分引用。

**关键词 / Keywords:** Muse Glimmer 1.5 benchmark, Muse-Glimmer-1.5-30B, Meta 30B local model, DFlash-2, INT4 QAT, NVFP4, GGUF, Unsloth UD v3.1, llama.cpp, vLLM, MLX, muse-inference, RTX 5090, 2x RTX 3090, M5 Pro, 1M context, 量化 速度 对比.

> 本仓记录 Muse Glimmer 1.5 的「量化 × 硬件 × 引擎」公开实测，方法与姊妹仓 `lifeidle/qwen4-35b-a3b-benchmarks`、`lifeidle/mistral-5-nano-nemochonk-95b-benchmarks` 一致，仅主模型不同。每条数据都有来源，完整逐条数据见 [BENCHMARKS.md](assets/BENCHMARKS.md)。

**先看这张：按档位选路线**

| 档位 | 首选路线 | 代表解码速度（单流） | 关键限制 |
| --- | --- | --- | --- |
| **16GB** | RTX 5060/5070 Ti 16GB NVFP4 / V100 16GB VTQ | 54.9（5060Ti）/ 227 structured（5070Ti）/ 331 DFlash（V100） | 权重 15.7GB 起；1M KV 需卸载或 INT8 |
| **24GB** | RTX 4090/3090 llama.cpp Q4_K + DFlash2 | 190–222（4090）/ 307 HumanEval（3090） | 权重+1M KV ≈22.1 GiB；1M 需 vision 卸载 CPU |
| **32GB** | RTX 5090 NVFP4 满 1M（vLLM）/ INT4（官方） | **341–376 reasoning**（NVFP4 满1M）/ 271.8 @128（INT4 官方） | NVFP4 仅 Blackwell 原生；满 1M 权重+KV 需 32GB |
| **48GB+** | RTX PRO 6000 / 2×3090 / Strix Halo | 171.9（PRO6000）/ 345（2×3090 code）/ 155（Strix Halo lists） | 多卡为 TP2/层切，聚合吞吐不混排 |
| **统一内存（Mac）** | M5 Ultra Helion / M5 Max muse-inference / M5 Pro llama.cpp | 67.2 @32K（M5 Ultra）/ 55.6（M5 Max 官方）/ 18.23（M5 Pro） | M5 Pro 满 1M KV 占 30 GB RSS |
| **新平台** | Intel Arc B70 / 昇腾 950 NPU / Google TPU v6e-1 | 98 DFlash（Arc B70）/ 258.8 MXFP8+DFlash（NPU）/ 64.7（TPU） | 均为社区一手；内核/引擎各不同，方向参考 |
| **服务器参考** | A100 / MI300X（官方） | 218.8 / 160.0 tok/s @128 | MI300X 为 AMD 桌面代理；AA 指数 34 |

**完整明细（全部 75 条，按档位分组、档位内按代表速度降序）**

> 每条都带来源链接；⚠ 表示衍生权重或内核优化对照，聚合吞吐在「质量/条件」里注明、不进单流速度。点来源可读原文与完整配置。

#### 16GB（4 条）

| 硬件 | 引擎 | 量化 | 上下文 | 解码 tok/s | Prefill | 质量 / 条件 | 显存 | 三层标签 | 来源 |
|---|---|---|---|---|---|---|---|---|---|
| AMD Radeon 8060S gfx1151（ROG Flow Z13，93W） | gufo + W4A4 prefill patches（Windows 11） | W4A4 / Q4_K | 2K–3.25K prefill | code 77.8 / math 72.9（W4A4）；128K 多轮 67.5 vs 12.6 | 680 @2K / 652 @3.25K（+16–28%） | 11/11 SHA-256 精确 vs 无 drafter；9/9 tool calls；math_nll 0.0998 | — | L1:16GB·AMD / L2:Q4_K·4-bit / L3:llama.cpp | [olishoc](https://github.com/olishoc/Muse-Glimmer-1.5-8060s-Optimisation) |
| RTX 5070 Ti 16GB（sm_120，300W） | Basalt + Logit-Lens steering | NVFP4 QAT（官方 ckpt） | 16K | 63 conv / 227 structured（接受 97.1%）/ 45 prose | 6,605 @16K | 0% 4-bit requantization drift；rank-1 方向审计 | 15.42 GiB 可用（权重 16.33 GiB 需 offload） | L1:16GB·NVIDIA / L2:NVFP4·4-bit / L3:vLLM | [HemangKumawat](https://github.com/HemangKumawat/glimmer-lens) |
| RTX 5060 Ti 16GB（1×，50/52 层在卡） | TheInfamousJrod tuned（冷 embedding offload） | NVFP4 / INT4 QAT | 131K（NVFP4 GGUF） | 54.9 R1 / 44.3 C1（50 层）；全 52 层 32.3 | 1,427 | 88.5 W；62.0 tok/s/100W | — | L1:16GB·NVIDIA / L2:NVFP4·4-bit / L3:llama.cpp | [TheInfamousJrod](https://github.com/TheInfamousJrod/muse-glimmer-1.5-30b-sm86-sm120-tuning) |
| Tesla V100-SXM2 16GB（1×，sm_70） | VoltaXceed-Dense v0.1.0（原生 CUDA） | VTQ_T4 4.125bpw / FITQ-128 3.73bpw | 32K（INT8 KV） | 纯 AR 34.79–38.01；DFlash structured 331.11 / code 233.86 / prose 113.17 | 1,470.8 @4K / 1,175.6 @32K | 100% 显存内、0% offload；≤58°C 主动冷却 best-of-3；韩/英双语测 | 14.87 / 15.51 GiB（<16GB） | L1:16GB·NVIDIA / L2:fractional_q4·3-bit / L3:vLLM | [wjsghk7664 VoltaXceed-Dens…](https://github.com/wjsghk7664/VoltaXceed-Dense) |

#### 24GB（12 条）

| 硬件 | 引擎 | 量化 | 上下文 | 解码 tok/s | Prefill | 质量 / 条件 | 显存 | 三层标签 | 来源 |
|---|---|---|---|---|---|---|---|---|---|
| NVIDIA RTX 3090 24GB（3×3090 主机中的单卡） | llama.cpp b13413（--spec-draft-n-max 16） | Unsloth UD-IQ4_XS + DFlash-2 drafter（KV q8_0） | 128K（KV q8_0） | short_code 576 tok/s（low effort）/ 667（off）；HumanEval 聚合墙钟 515 / 574 | 6,814 @98K | HumanEval 12/164（+7.3pp vs Qwen4 同 reasoning low）；3-run 平均，原始 TSV 在仓内 | — | L1:24GB·NVIDIA / L2:UD-IQ·4-bit / L3:llama.cpp | [sayomiyori/glimmer15-lab](https://github.com/sayomiyori/glimmer15-lab) |
| RTX 3090 24GB（300W） | llama-server（fused MLP kernels，512K Full Patch） | EXL3 4.0 bpw（Meta INT4 目标 + 校准 DFlash-2 + 6-bit 视觉卸载） | 512K（18.7 GiB）/ 1M（20.4 GiB） | code 307 tok/s HumanEval / 286 GSM8K；prose 102–126（266 sustained）；1M 下 17.8 @908K | 2,626 @56K / 1,148 @352K；1M 档 2,953 @32K / 970 @500K | ⚠ HumanEval 39/40、GSM8K 40/40；1M 下 3/3 针 @500K & 908K | 18.7 GiB 峰值（512K，~4.8 free）/ 20.4 GiB（1M） | L1:24GB·NVIDIA / L2:UD-Q·4-bit / L3:llama.cpp | [danbunnell](https://github.com/danbunnell/muse-glimmer-1.5-rtx3090) |
| RTX 3090 24GB（13700K） | glimmer-turbo patched llama.cpp（compact INT4 kernels） | Meta INT4 QAT + q8_0 KV（紧凑 INT4 kernels + lossless draft trees） | 262,144（q8_0 KV；524,288 亦可 fit） | 长上下文 C++ 41 → 156 → 272 tok/s（stock → 一档 → turbo）；agent 会话 1.7–2.1× | — | ⚠ 同输出（lossless draft trees）；server VRAM 17,882 MiB vs stock 19,150 | 17.882 GiB（turbo） | L1:24GB·NVIDIA / L2:INT4-QAT·4-bit / L3:llama.cpp | [NevermindNilas](https://github.com/NevermindNilas/glimmer-turbo) |
| RTX 4090 24GB（400W，~2.4GB 桌面占用） | llama.cpp CUDA sm_89（fused Q4_1 MMA FlashAttention + PR #35154 + AVX2 Top-K） | Meta QAD INT4 Q4_K GGUF（~18.0 GiB 含视觉） | 655,360 tokens 统一 KV 池，1–4 并发 | 单流 code 190–222 tok/s；100K 后续 146.6；400K 后续 78–118；4 流聚合 486–534（133–140/流） | 4×50K 并发首槽 2,740 tok/s | DFlash2 开启；长上下文针召回已验证；vs stock +10–13% 4 流 / +38% 长上下文 | 22,396 MiB @524K（比 stock −530 MiB） | L1:24GB·NVIDIA / L2:INT4-QAT·4-bit / L3:llama.cpp | [lucataco](https://github.com/lucataco/Muse-Glimmer-1.5-RTX-4090) |
| Windows 11（glimmer-turbo-win，RTX 3090） | ApatheticMioz glimmer-turbo Windows 原生构建 | Q4_K + DFlash-2 | 32K / 126K / 513K | code 198–199（low）/ 140–150（high）；math 190–214；prose 122–139 | 1,240 @32K / 962 @126K / 587 @513K | 冷针 512,997-token 提示仍 73.2 tok/s；secret 在 reasoning 中复现 | — | L1:24GB·NVIDIA / L2:Q4_K·4-bit / L3:llama.cpp | [ApatheticMioz](https://github.com/ApatheticMioz/glimmer-turbo-win) |
| RTX 5090 Laptop 24GB（GB20? 移动卡，240W） | vLLM v2（PR #75696 + 指数/块 DFlash-2 + SM120 fusions） | Meta NVFP4 QAT + DFlash-2（BLNHC BF16 SWA + NVFP4 全局） | 512K Vision / 1M Text-Only（1,083K KV pool） | reasoning 189.7（peak 194.3）tok/s；code 173.5；greedy 198.5；4 流 482.8（134.8/流） | 4,363 tok/s（短）/ 2,054 @202K；TTFT 86–90 ms | 502K 针 PASS；无 DFlash2 基线仅 41.3 tok/s；llama.cpp 备选 150.1 code / 768K | 512K 档 ~21.9 GB；1M 档 24 GB 内 | L1:24GB·NVIDIA / L2:NVFP4·4-bit / L3:vLLM | [batschu](https://github.com/batschu/Muse-Glimmer-1.5-30B-RTX5090M-vLLM) |
| 1–2× RTX 3090 24GB（llama.cpp Q4_K） | lulakien 1M KV probe + DFlash-2 | Q4_K | 1M | code 144–269（greedy）；1M 深度 decode 196（accept 5.1） | ~1,030 @1M（冷 971s） | needle 3/3；4 agent 短流 477–540 聚合（非单流） | — | L1:24GB·NVIDIA / L2:Q4_K·4-bit / L3:llama.cpp | [lulakien](https://github.com/lulakien/muse-glimmer-1.5-30b-rtx3090) |
| RTX 3090 24GB（300W） | vLLM 128K Auto launcher | Meta INT4 权重 + vLLM + DFlash-2 | 128K（129,434-token 实测） | 长日志场景生成 ~131.5 tok/s；129K prompt 首 token 94.55 s，缓存后 0.39 s | 129,434 token prompt 94.55 s → 首 token | 含 benchmark 客户端与 2026-12-19 实测 | — | L1:24GB·NVIDIA / L2:INT4-QAT·4-bit / L3:vLLM | [Cesar7220](https://github.com/Cesar7220/Muse-Glimmer-1.5-30B-RTX3090) |
| RTX 3090 24GB（262.5W 限功耗） | bgeneto 优化引擎 | Q4_K | 256K | code ~113 单流 / ~176 聚合@3 流；两次 Q4_K 单流 88.2 / 106.9 | — | ±10% run-to-run（T=1.0）；3×256K 上下文聚合 763（非单流） | — | L1:24GB·NVIDIA / L2:Q4_K·4-bit / L3:llama.cpp | [bgeneto](https://github.com/bgeneto/muse-glimmer-3090) |
| RTX 5090 Laptop / RTX 4000（inordic 配置） | inordic optimized（speed.py） | 4-bit | 83K | 76 chat / 204 agent / 512 复制 / 4,632 读 36K（live） | 1,653 @36K / 1,486 @83K | 三机对比；读 prompt 达 4,442–4,482（优化） | — | L1:24GB·NVIDIA / L2:Q4_K·4-bit / L3:llama.cpp | [inordic](https://github.com/inordic/Muse-glimmer-1-5-RTX5090M-RTX4000) |
| RTX 4090 24GB + 128GB DDR5（i9-13900K，Win11，桌面占用 ~1.05 GiB） | llama.cpp 本地审计（q8_0 KV，32768 ctx，Q4_K_M mmproj） | Unsloth UD-Q4_K_XL（15.69 GB / 4.50 BPW）与 UD-Q5_K_XL（21.78 GB / 6.25 BPW） | 32,768 | UD-Q4_K_XL 53.42/53.44/53.35（mean 53.40）tok/s；UD-Q5_K_XL 41.01–41.03（mean 41.02）；DFlash2 Q4 ~103 / Q5 ~80 | 2,378 @564 → 3,471 @22,719（Q4）；Q5 2,067 → 3,189 | 针测试全过；Q4 比 Q5 快 30%，剩 6.1 GiB vs 891 MiB VRAM | Q4 6.1 GiB free / Q5 891 MiB free（DFlash2 Q5 仅 649 MiB free） | L1:24GB·NVIDIA / L2:UD-Q·4-bit / L3:llama.cpp | [adeism](https://github.com/adeism/muse-glimmer-1.5-30b-rtx4090-audit) |
| RTX 3090 24GB（vLLM Ampere，INT4 变体） | vLLM + Marlin/Humming（INT4 16-bit activations） | INT4-vLLM / INT4-Hybrid / W4 | 3.2M KV pool | INT4-vLLM prose 95 / code 333；Meta INT4 plugin prose 79 / code 324；W4 prose 99 / code 277 | 2,555 @8K / 2,739 @131K（W6） | Top-1 90.21% / 92.67%（W4）vs BF16；GSM8K 0.9727；C4 聚合 206–210（非单流） | 15.51 GiB（INT4-vLLM） | L1:24GB·NVIDIA / L2:INT4-QAT·4-bit / L3:vLLM | [guilhermedemelocabral](https://github.com/guilhermedemelocabral/muse-glimmer-1.5-int4-vllm-ampere) |

#### 32GB（12 条）

| 硬件 | 引擎 | 量化 | 上下文 | 解码 tok/s | Prefill | 质量 / 条件 | 显存 | 三层标签 | 来源 |
|---|---|---|---|---|---|---|---|---|---|
| RTX 5090 32GB（CUDA/CUTLASS 原生） | filliptm muse-glimmer-cuda（自定义 CUDA Graph） | NVFP4 | 12K | 428.2 coding / 423.1 JSON（DFlash-2 无损） | 7,815 @512 / 8,951 @4K / 8,248 @12K | 16/16 质量 gate；768/768 位精确；聚合另计 | — | L1:32GB·NVIDIA / L2:NVFP4·4-bit / L3:muse-inference | [filliptm](https://github.com/filliptm/muse-glimmer-cuda) |
| RTX 5090（sm_120a） | 自写 CUDA kernels + Rust 服务 + DSpark 投机解码 | Meta NVFP4 QAT + DFlash-2（DSpark） | 单流到 80 并发 | 单流 240.9 tok/s；B=8 227.4/流（1,819 聚合）；B=80 79.0/流（6,321.7 聚合） | — | ⚠ B=80/K=6/T=256 接受 83.5%；结构化 completion 单流 >400 tok/s | — | L1:32GB·NVIDIA / L2:NVFP4·4-bit / L3:vLLM | [surya501](https://github.com/surya501/muse-glimmer-5090) |
| RTX 5090 32GB | vLLM（upstream nightly） | Meta NVFP4 QAT + DFlash-2 | — | 单请求 204 tok/s（6 次中位 155–350）；4 并发 476 聚合（113–301/流） | 9,360 tok/s @2.9K；8,220 @21.7K | 草稿命中率随提示变化；同机 Qwen4-35B-A3B 对比 262 tok/s / 17,900 prefill | — | L1:32GB·NVIDIA / L2:NVFP4·4-bit / L3:vLLM | [leo-dcfa](https://github.com/leo-dcfa/muse-glimmer-1.5-vllm-rtx5090) |
| Whizzfer 引擎（NVFP4 + DFlash-2） | Whizzfer（官方 NVFP4 + DFlash-2） | NVFP4 QAT | 256K（3.7KB/t） | 183 单流；tool calls 183.1 / 123K warm 127.6 / 123K cold 116.6 | — | 1.25–1.90× vs baseline；3/3 needle @123K；99.98% prefix hit warm | — | L1:32GB·NVIDIA / L2:NVFP4·4-bit / L3:vLLM | [WhizzleWhizzle](https://github.com/WhizzleWhizzle/whizzfer) |
| RTX 5090 32GB（INT4，官方） | Meta muse-inference（blog 官方表） | INT4 QAT（INT4w/INT8a） | 128/512/2K/8K/32K/128K | 271.8 / 257.5 / 246.7 / 251.6 / 230.3 / 182.7 tok/s | 5.4K / 8.5K / 9.7K / 8.8K / 7.8K / 5.4K tok/s | 128K 输入时仍有 182.7 tok/s；官方单请求峰值 | 权重+1M KV ≈22.1 GiB（另需 2.5–3.5 GiB 缓冲） | L1:32GB·NVIDIA / L2:INT4-QAT·4-bit / L3:muse-inference | [Meta 官方博客 · Inference Thro…](https://research.meta.ai/blog/muse-glimmer-1-5) |
| RTX 5090 32GB（Unsloth Desktop） | Unsloth Desktop / llama.cpp | UD-Q4_K_XL（15.69 GB，从 Meta INT4 QAT 直转，99.90% 权重精确） | — | 170 tok/s（Unsloth 官方） | — | vs QAT 参考：mean KLD 0.01330（Meta 自带 GGUF 0.01348）；top-1 99.31% | 17 GB+ 显存/内存；1M KV 全注意力层估计 13 GiB | L1:32GB·NVIDIA / L2:UD-Q·4-bit / L3:llama.cpp | [Unsloth 官方文档（2026-12-19 更新…](https://unsloth.ai/docs/models/muse-glimmer) |
| RTX 5090 32GB（NVFP4，官方） | Meta muse-inference（blog 官方表） | NVFP4 QAT（Blackwell 原生） | 128/512/2K/8K/32K/128K | 258.6 / 258.5 / 254.5 / 245.6 / 226.7 / 162.1 tok/s | 4.0K / 10.4K / 12.9K / 11.6K / 10.0K / 6.8K tok/s | DFlash2 投机解码；batch=1；16 token/step | 权重+1M KV ≈21.8 GiB（另需 2.5–3.5 GiB 缓冲） | L1:32GB·NVIDIA / L2:NVFP4·4-bit / L3:muse-inference | [Meta 官方博客 · Inference Thro…](https://research.meta.ai/blog/muse-glimmer-1-5) |
| RTX 5090 32GB（NVFP4，1M ctx） | vLLM + Triton 融合（patch_muse_fusions.py） | NVFP4 QAT（W4A4） | 1,048,576 tok | 161 prose / 341–376 reasoning（峰值 433）/ 256–296 code @T1.0 | 11.6K @1K / 9.5K @32K / 3.5K @346K | C4 聚合 818–878（246/流）；1M 全上下文；DFlash 15 | 17.43 GB 权重 + 1.87 GB drafter | L1:32GB·NVIDIA / L2:NVFP4·4-bit / L3:vLLM | [mxfp0](https://github.com/mxfp0/Muse-Glimmer-1.5-30B-NVFP4-RTX-5090) |
| RTX 5090（NVFP4，GEMV 优化） | bloomery attention GEMV 核 | NVFP4 | depth 128 / 4096 | 31.9 → 82.2（+157.7%）；depth 4096 31.78 → 81.2 | — | ⚠ PR 一手 A/B；置信区间 ±0.24 | — | L1:32GB·NVIDIA / L2:NVFP4·4-bit / L3:muse-inference | [midagedev/bloomery PR #139…](https://github.com/midagedev/bloomery/pull/1390) |
| Intel Arc Pro B65 32GB（20 Xe 核） | xe-serve 0.17.0-rc.1 | INT4 QAT（fractional_q4，INT4 KV） | 262K（KV int4） | 29.19 串行 / 67.09 DFlash-2 K15（接受 12-20%） | 1,564 @13.3K / 1,069 @62.4K | 非官方验证卡；C1；reasoning xhigh；精度 gate 见 issue | 19.4 GB used / 13.3 GB free | L1:32GB·Intel / L2:INT4-QAT·4-bit / L3:vLLM | [SergiioB xe-serve issue #2…](https://github.com/SergiioB/xe-serve/issues/209) |
| Apple M2 Pro 32GB（~200 GB/s 统一内存，MLX 原生 NVFP4） | MLX 原生零拷贝 NVFP4 引擎 + Metal 融合内核（P2 实验） | Meta NVFP4 官方权重（MLX 零拷贝）+ DFlash-2（P2,B=4,V=4） | 短上下文 essay / math 20 题（20/20） | 基线 10.42 → P2 12.70–12.91（+21.9–23.9%）；math 17.29–21.23（接受 86.8%） | — | math 子集 20/20；P2 + DFlash-2 2 轮 257.4 s vs 基线 393.4 s（1.53×）；同钟 A/B 交错 | 16.11–18.06 GB 峰值 | L1:32GB·Apple / L2:NVFP4·4-bit / L3:MLX | [McStudBacon/mac-llm-limits](https://github.com/McStudBacon/mac-llm-limits) |
| Tenstorrent Blackhole p150a 32GB GDDR6（单卡） | TTNN v7（Blackhole，自定义 DRAM-streaming 内核 + FastAttnPrep/FastConcatGate） | BFP4-GPTQ 目标 + BF16 DFlash-2；或 INT4 目标+INT4 drafter | 512K（k8v4 环形 KV） | BFP4-GPTQ 40.21 code / 32.71 prose；INT4 40.95/40.50；Path A 21.84–21.98；16K 48.12–57.97；64K 36.44–39.69 | warm：2,493.9–2,854.3 @16K / 2,416.5–2,509.5 @64K | 512K DFlash-2 41.37 tok/s；BFP4-GPTQ accept 2.00/15；INT4 3.12–4.00/15；greedy | 32 GB GDDR6（单卡，100% 驻留） | L1:32GB·Tenstorrent / L2:BFP4-GPTQ·4-bit / L3:TTNN | [duycaoxyz/muse-glimmer-1.5…](https://github.com/duycaoxyz/muse-glimmer-1.5-p150a) |

#### 48GB+（16 条）

| 硬件 | 引擎 | 量化 | 上下文 | 解码 tok/s | Prefill | 质量 / 条件 | 显存 | 三层标签 | 来源 |
|---|---|---|---|---|---|---|---|---|---|
| NVIDIA V100 16/32GB（sm80/sm86，250W）+ RTX 3090 对照 | native fractional_q4 backend + vLLM serving | Meta fractional_q4（native sm80/sm86 CUDA kernels） | 2K–128K | V100 250W 单流 prose 160 / code 401 / counting 691 tok/s；8 流 609/1,369/2,622；3090 lossless 132/312/533 | 4,784 @2K / 4,376 @32K / 3,198 @128K（V100 250W） | ⚠ 8 用户聚合；180W 档 141/352/604；同权重 3090 lossless | 2.86M KV tokens | L1:48GB+·NVIDIA / L2:INT4-QAT·4-bit / L3:vLLM | [snailbrainx](https://github.com/snailbrainx/muse-glimmer-1.5-sm80) |
| NVIDIA RTX PRO 6000 Blackwell Workstation 96GB（SM120，97,887 MiB） | SGLang 定制（Wave 11，SM120 NVFP4 KV 内核 + 自适应 DFlash-2） | Meta NVFP4 QAD + DFlash-2（NVFP4 unit-global KV） | 512K（28.9×512K KV 池） | 422.9 低思考 / 342.7 高思考 tok/s（c=1）；code T0 272.9 / T1 169.7；c=64 聚合 5,877.2（非单流） | 13,788 @64K / 12,382 @128K；10,295 @256K / 7,680 @557K（72.49 s） | Wave 11：c=1 值为 DFlash-2 接受后有效吞吐；c=64 为并发聚合不计单流；初始化可用 VRAM 2.00 GB | KV 池 15,139,712 / SWA 136,256 tokens；97,887 MiB 卡 | L1:48GB+·NVIDIA / L2:NVFP4·4-bit / L3:SGLang | [SSHdotCodes](https://github.com/SSHdotCodes/muse-glimmer-1.5-sm120) |
| 2× RTX 3090 24GB（NVFP4） | LogosIsLife vLLM 配方 | NVFP4 + Exact INT4 | 262K | tool 337 / SQL 322 / code 314 / math 311 / image 307 / JSON 301；prose 181 | — | 结构化 300+ 单流；8 流聚合 ~520（非单流）；515K 提示下降 16 tok/s | — | L1:48GB+·NVIDIA / L2:NVFP4·4-bit / L3:vLLM | [LogosIsLife](https://github.com/LogosIsLife/muse-1.5-nvfp4-2x3090) |
| 2× RTX PRO B5000 + A4000（4 GPU 异构） | nvblink v0（异构推理引擎） | NVFP4（官方 .pte） | 32K | 320.0 output tok/s（4GPU 异构）/ 299.8（2× B5000 DP） | 16,962 tok/s uncached prefill | 117.21 turns/min；3 层前缀缓存 63-64% 命中 | — | L1:48GB+·NVIDIA / L2:NVFP4·4-bit / L3:muse-inference | [jbellis/nvblink](https://github.com/jbellis/nvblink) |
| 4× RTX 3090 24GB（TP4，Full BF16 1M） | vLLM #75696 + PyNCCL + DFlash-2 | BF16（NVFP4 drafter） | 1M（1.10M BF16 KV）LM | 220.6 R1 / 148.5 C1（Full BF16） | 3,081 / 3,032 | quality GOLD/PASS（99.36% comb）；4-bit 档 358.0 R1 | 1,222.4 W 均功耗 | L1:48GB+·NVIDIA / L2:BF16·FP / L3:vLLM | [TheInfamousJrod](https://github.com/TheInfamousJrod/muse-glimmer-1.5-30b-sm86-sm120-tuning) |
| RTX PRO 5000 72GB（SM120，1×） | Linux NVFP4 recipe | NVFP4 + MXFP8 prefill | 近 1M（仅 32K 通过检索） | 192.54 / 210.95（two-turn coding） | 2,849 / 4,350（~6,300→1,230 @长上下文） | 32K 针通过，近 1M 失败；TTFT 5→853s | — | L1:48GB+·NVIDIA / L2:NVFP4·4-bit / L3:vLLM | [joneswatw46](https://github.com/joneswatw46/muse-30b-rtx5000) |
| 2× Tesla V100-SXM2 32GB（NVLink2，TP2） | llama.cpp e922afc6e + Volta 补丁 | UD-Q4_K_XL | 128K | code 191.1（峰 212.8）/ reasoning 104.3 / 32K 254.0 / 128K 224.3 | — | C2/C4 聚合 172.1 / 174.9；Hard IQ 峰值 323.8 | — | L1:48GB+·NVIDIA / L2:UD-Q·4-bit / L3:llama.cpp | [kukukalaz llama-volta-glim…](https://github.com/kukukalaz/llama-volta-glimmer) |
| RTX PRO 6000 Blackwell 96GB（Colab G4） | llama.cpp 76559a2 / vLLM 0.35.0 | INT4 Q4_K / Q8_0 / BF16 | 32K（vLLM BF16） | 171.86 Q4_K+DFlash（峰值 207.4）；BF16 25.2 | 560–2,849（按长度/引擎） | peak 聚合 726.14 @C32（非单流）；32K BF16 36.66 @C4 | 21.9 GB（INT4）/ 86.1 GB（BF16 32K） | L1:48GB+·NVIDIA / L2:Q4_K·4-bit / L3:llama.cpp·vLLM | [thehenrylabsdev](https://github.com/thehenrylabsdev/muse-glimmer-1.5-benchmark) |
| AMD Strix Halo（gfx1151，128GB） | snailbrainx llama.cpp patches（prefill 优化） | Q4_K + DFlash-2 | 2K–28.8K | lists 155.1 / code 64.1 / prose 34.7；长上下文 39.1–50.3 | 673 @2K / 654 @8K / 628 @16K / 596 @28.8K | prefill 2.01–2.41× vs upstream；12,819 tok 多轮 67.5 vs 12.6 | — | L1:48GB+·AMD / L2:Q4_K·4-bit / L3:llama.cpp | [snailbrainx](https://github.com/snailbrainx/muse-glimmer-1.5-strix-halo) |
| NVIDIA RTX PRO 6000 Blackwell Max-Q 96GB | TensorFold CUDA（NVFP4 W4A4 + DFlash-2） | TensorFold NVFP4 W4A4（自定 pack）+ DFlash-2 | 短文 / 2 并发 / 长文 | 一般生成 6 题中位 145.86 tok/s（旧 llama.cpp Q4_K 75.73，1.93×） | — | ⚠ 英日翻译 24 件 33.976 s → 22.942 s；⚠ 自定 NVFP4 W4A4 权重，与官方量化不混比 | 96GB | L1:48GB+·NVIDIA / L2:NVFP4·4-bit / L3:TensorFold | [rluisr/Muse-Glimmer-1.5-30…](https://github.com/rluisr/Muse-Glimmer-1.5-30B-tensorfold-receipe) |
| 2× AMD Radeon RX 7900 XTX 24GB（gfx1100，ROCm 10.0，TP2） | llama.cpp fork（TP2 + HIP P2P + RDNA3 验证内核） | Muse-Glimmer 1.5 30B INT4（三文件 19.23GB）+ 自适应 DFlash | 256K（视觉开启） | C++ 130.37（固定）/ 韩文 prose 46.95（固定 39.30，+19.4%）；192-token 校验 43.36→49.35（+13.8%）；128K 英文 57.91 / C++ 124.92 | ~1,328（固定）/ 1,323（自适应） | 吞吐测量，未评测质量；prose 输出在 300–368 token 后分歧 | 三文件 19.23GB + KV | L1:48GB+·AMD / L2:其他·4-bit / L3:llama.cpp | [ushotmireal/muse-glimmer-r…](https://github.com/ushotmireal/muse-glimmer-rdna3) |
| NVIDIA CMP 170HX 80GB（GA100 sm80，175W） | vLLM 0.35 dev（BF16 KV，chunked prefill 8192） | W8A8 INT8 / LiberShift W8A8（Recipe） | 8K prefill / 1K in-512 out | Recipe 40.1 @C1（BF16 20.9 / W8A8 31.3）；C4 147.6；C16 459.3 | 3,992 @8K（Recipe） | prefill 受 175W 功耗限制；BF16 tensor core；GSM8K 等质量见 README | — | L1:48GB+·NVIDIA / L2:INT4-QAT·混合 / L3:vLLM | [kprinssu](https://github.com/kprinssu/muse-glimmer-170hx) |
| Intel Arc Pro B70（1×） | B-Line GPU 1.4.0（xe-serve 系） | INT4 | 32K | 23.7–25.3 | 1,370–1,410 @4K / 1,302 @32K | PR 一手实测；1×B70 | — | L1:48GB+·Intel / L2:INT4-QAT·4-bit / L3:vLLM | [nxtlvlyt/b-line PR #52](https://github.com/nxtlvlyt/b-line/pull/52) |
| 2× Intel Arc Pro B70（SYCL/Level-Zero） | muse-glimmer-intel-serve（oracle-first） | BF16 + Q8 DFlash-2 assistant | 2,048 | 18.37 纯 BF16；DFlash code 98 / list 157 / story 22 | 2,442 @2,048 | 12 项测试全过；BF16 为 2×B70；Q8 drafter | — | L1:48GB+·Intel / L2:BF16·FP / L3:muse-inference | [mjsabby](https://github.com/mjsabby/muse-glimmer-intel-serve) |
| 1× / 2× DGX Spark GB10（TP1/TP2） | PlusTen-AI GB10 专用内核 | NVFP4（W4A4，GB10 专用核） | 8K | TP2 code 80.4 / JSON 84.3；TP1 code 47.2（1 agent） | — | TP2 4 并发 JSON 310.9 聚合（非单流） | — | L1:48GB+·NVIDIA / L2:NVFP4·4-bit / L3:vLLM | [PlusTen-AI](https://github.com/PlusTen-AI/Muse-Glimmer-1.5-TP1-2) |
| NVIDIA Blackwell RTX PRO 6000 96GB / RTX 5090 32GB / 24GB / 16GB | NVIDIA Hyperflare（Rust helios）native Blackwell kernels | EXL3 3.0–5.0 bpw + DFlash-2 QAT W4A16_NVFP4 | 1M（≥32GB）/ 256K（24GB）/ 128K（16GB） | —（README 给配置档位与收据，未在首页列速度） | — | ⚠ 每个数字带 receipt；4.0bpw 32GB 档 256K ctx / 8 并发；16GB 档 3.0bpw 128K | 16GB 档 KV 13.793 GiB（<14.5 GiB gate） | L1:48GB+·NVIDIA / L2:UD-Q·3-bit / L3:vLLM | [aktor-lab](https://github.com/aktor-lab/Muse-Glimmer-1.5-30B-Hyperflare) |

#### 统一内存（19 条）

| 硬件 | 引擎 | 量化 | 上下文 | 解码 tok/s | Prefill | 质量 / 条件 | 显存 | 三层标签 | 来源 |
|---|---|---|---|---|---|---|---|---|---|
| Apple M5 Ultra（512GB，Metal 4） | 自写 EXL3/NAX kernels（Metal 4 FlashAttention + GEMM） | EXL3 4.0/3.5/3.0/2.5 bpw + Q4 NAX DFlash-2 | 1M 上下文，4K–35K prefill | 4.0 bpw spec avg 177.6 / 结构化 344.1；2.5 bpw 15.94 GiB plain 50.5 / spec 155.5 tok/s | 1,412–1,527 tok/s 冷 prefill（4K→35K） | ⚠ 10/10 logic、49/50 GSM8K、6/6 vision、18/18 structured、0/64 投机不一致 | 2.5 bpw 15.94 GiB | L1:统一内存·Apple / L2:UD-Q·2-bit / L3:llama.cpp | [cantkow](https://github.com/cantkow/muse-glimmer-15-30b-exl3-m5-ultra) |
| Apple M5 Max 40-core GPU 64GB（Splax v2.1.0，Splash 分支） | Splax v2.1.0（incoai/splash v1.9.0 分支，Metal 4 + NVFP4 KV） | Meta INT4-Q4_K GGUF + DFlash-2（16-row tree） | 128K–1M（NVFP4 KV 3.66 GiB @1M） | 146.8–161.3 EN coding / 184.1 structured / 101.8 T=1.0 / 82.0 prose；8K 142.0；69K needle 97.6 | 1,328 @36K（INT8 KV） | vs Meta 官方 M5 Max 2.64–2.90×（短）/ 2.84×（8K）；69K needle 100% exact；NVFP4 KV 省 45.5% vs INT8 | 17.1–17.6 GiB（权重+KV）；1M 全局 KV ~3.66 GiB | L1:统一内存·Apple / L2:Q4_K·4-bit / L3:Splax | [rioq0w0p/splax](https://github.com/rioq0w0p/splax) |
| NVIDIA DGX Spark GB10（121.6 GiB 统一内存，arm64） | vLLM 0.36 nightly（Humming W4A16/W4A4 + FlashInfer + 概率/块 DFlash-2） | Meta NVFP4 QAT（17.4 GB）+ DFlash-2（1.9 GB） | 1,048,576 单请求；KV 池 9.6M（可选 17.5M）token | C1 code 76.7 / prose 54.5 / reasoning 80.4 tok/s；C32 聚合 code 1,128.1 / prose 515.3 | — | C64 聚合 code 1,273.4 / prose 762.9；64 并发 0 错误；4/4 针（最大 KV 档） | 活动权重 15.052 GB + drafter 1.870 GB = 16.922 GB | L1:统一内存·NVIDIA / L2:NVFP4·4-bit / L3:vLLM | [tonyd2wild](https://github.com/tonyd2wild/Muse-Glimmer-1.5-30B-NVFP4-DGX-Spark) |
| Apple M5 Max（Pulsar 1.4.0） | Pulsar 1.4.0 + DFlash2 draft | 4-bit（MLX，text） | — | chat 72–121 / code edits 145–156（Meta 官方 50–55.6 对照） | — | 2026-12-19 新增；与 Meta 官方同卡对照 | — | L1:统一内存·Apple / L2:Q4_K·4-bit / L3:MLX | [loopai-hq/pulsar](https://github.com/loopai-hq/pulsar) |
| AMD Strix Halo 96GiB（Ryzen AI Max+ 395，Vulkan ROCm） | llama.cpp patched Vulkan（ub=1024）+ MTP n=1 | Q4_K GGUF（14.60 GiB）+ q8_0 KV | 131K；4 prompts 并发 | 12 任务 French bench 47.1 t/s；裸 tg128 34.0；DFlash2 code 31–54.5（accept 60–98%） | pp512 629.0 / pp2048 791.3；长 prefill 749→609 @37K→126K | ⚠ n=6 甜点，n=9 遇 Vulkan GEMM cliff；服务器 4 prompt 41.40 tok/s 聚合 | — | L1:统一内存·AMD / L2:Q4_K·4-bit / L3:llama.cpp | [iamsupersocks](https://github.com/iamsupersocks/strix-halo-llm-bench) |
| Apple M5 Max（官方） | Meta muse-inference / ExecuTorch（blog 官方表） | INT4 QAT（Apple Neural Accelerator） | 128/512/2K/8K/32K/128K | 55.6 / 54.8 / 50.0 / 50.0 / 49.8 / 45.8 tok/s | 1.4K / 1.5K / 1.4K / 1.3K / 1.2K / 812 tok/s | M5 Max 每步验证 8 token（1 anchor + 7 drafted），其他设备 16 | 统一内存 32GB 档 | L1:统一内存·Apple / L2:INT4-QAT·4-bit / L3:muse-inference | [Meta 官方博客](https://research.meta.ai/blog/muse-glimmer-1-5) |
| AMD RDNA3（gfx1100 / 8060S iGPU，Windows Vulkan + ROCm HIP） | llama.cpp Vulkan patches（prefill +25%）+ DFlash2 n_max 12 | Q4_K GGUF（15.686 GB） | pp512/2048 | plain tg128 41.0 tok/s；DFlash2 warm 90.5（n_max 12）；8060S iGPU 14.4 | pp512 854.7（+24.5%）/ pp2048 830.5–843.4；8060S 360.5 | ⚠ ROCm HIP：pp512 979.7 / pp2048 994.2、tg128 38.5、DFlash2 92.8（n_max 11） | — | L1:统一内存·AMD / L2:Q4_K·4-bit / L3:llama.cpp | [FeliksMaks](https://github.com/FeliksMaks/MuseGlimmer-AMD) |
| NVIDIA DGX Spark GB10（121.6GiB，arm64，~273 GB/s） | SGLang day-0 PR #59492 + cuDNN FP4 + DFlash-2（Docker） | Meta NVFP4 QAT + DFlash-2 | 1M+ | SGLang 单请求 38–40 tok/s；4 并发 117–138；llama.cpp INT4 备选 ~13 plain | FP4 FFN prefill 是 llama.cpp 2×；8K prompt 缓存复用 0.27 s | 工具调用/视觉/agent loop 实测；输出不变 | 273 GB/s 带宽上限；plain decode ~13 tok/s | L1:统一内存·NVIDIA / L2:NVFP4·4-bit / L3:vLLM | [dedene](https://github.com/dedene/Muse-Glimmer-1.5-30B-DGX-Spark) |
| 2× NVIDIA DGX Spark GB10（121GiB 统一，TP2 over RoCE） | llama.cpp TP2（layer split） | Meta INT4 Q4_K（~14.59 GiB）+ DFlash-2 | 256K；单卡 1M | TP2+DFlash2 code 68.9–146.0 / reasoning 76.4–93.1 / prose 35.8–38.4 tok/s；TP1 code 34.7 | 2,010→1,801 tok/s（TP2）；8K 1,956、16K 1,943、32K 1,876 | 每卡权重 7.65 GiB；8K 8 并发 64.1 tok/s | 7.65 GiB/卡 + 1.9 GB drafter | L1:统一内存·NVIDIA / L2:INT4-QAT·4-bit / L3:llama.cpp | [floriandewes](https://github.com/floriandewes/Muse-Glimmer-1.5-30B-2DGX-Sparks) |
| Apple M5 Max 128GB（自研 Metal 4 单模型服务器） | 自研 Metal 4 引擎（不链接 llama.cpp/ggml） | GGUF UD-Q4_K_XL / Q8_0 / UD-IQ2_XXS + DFlash drafter Q8_0 | 多档 prefill（660–960 tok/s） | 带 DFlash drafter 38–156（代码）；无 drafter 17–30（Q8_0 17 / UD-Q4_K_XL 30 / IQ2_XXS 27） | 660–960 tok/s | M5 Max 2026-12-19 chat API 实测（reasoning_effort=low）；三档 GGUF；无质量评测 | 模型文件 + ~8GB（drafter+视觉） | L1:统一内存·Apple / L2:UD-Q·4-bit / L3:Metal 4 | [timtaranov/muse-glimmer-1.…](https://github.com/timtaranov/muse-glimmer-1.5-30B-metal) |
| AMD Strix Halo（gfx1151，128GB 统一内存） | Gufo + GGML ROCm extension | Q4_K GGUF + Gufo extension | — | code 15.2 → 87.3、math 15.2 → 88.8、prose 15.2 → 26.0 tok/s（DFlash2 前后） | 748 tok/s prompt | ⚠ Gufo 引擎扩展 | — | L1:统一内存·AMD / L2:Q4_K·4-bit / L3:llama.cpp | [franzmoca](https://github.com/franzmoca/muse-glimmer-gufo-extension) |
| Apple M2 Pro 16GB（200 GB/s，Metal 工作集 12,124 MiB） | oMLX + oQe WLS MLX + MLX DFlash-2 drafter（bit-exact QAT） | oQe WLS MLX（imatrix-weighted 2/3-bit）+ Meta QAT DFlash-2 | 32K 混合 Q4_1/F16 SWA KV | tool call 34.0、reasoning 29.7、math 27.4、Python code 22.1 tok/s；官方 Q4_K GGUF 在此卡仅 0.08 t/s（swap） | 80.1 tok/s @5K cold prefill | ⚠ tool/math/code 功能测试 PASS；oQe 10.8G PPL 8.40 vs Q8_0 7.77；零 OOM、零 sudo | 默认 12,124 MiB Metal 工作集内 | L1:统一内存·Apple / L2:UD-IQ·2-bit / L3:MLX | [VibeCodyH](https://github.com/VibeCodyH/glimmer15-16gb-mac) |
| Apple M4 Max（mlx-vlm，oQ5e 5-bit 混精） | mlx-vlm（Neywa-Labs build，支持 Muse Glimmer 1.5 图像位置） | mogra-ai oQ5e（~5-bit mixed-precision） | 167–912 prompt tokens（smoke） | text 19.74 / image 19.24 / JSON 18.88 tok/s（generation_tps） | text 175.0 / image 140.6 / JSON 108.6 prompt_tps | smoke：text/image/JSON 输出通过；oQ6e 对照 text 7.04（重跑 JSON）；结果在 results/ | 峰值 24.2–24.8 GB | L1:统一内存·Apple / L2:oQe·5-bit / L3:MLX | [bhargavms/muse-glimmer-mlx](https://github.com/bhargavms/muse-glimmer-mlx) |
| Apple M5 Pro Mac mini 64GB（307 GB/s，macOS 27.2.1） | llama.cpp 4-bit（作者实测，temp 0，reasoning low，256 gen） | llama.cpp 4-bit INT4 Q4_K（Meta QAT GGUF） | 512 / 128K，KV 满 1,048,576 | 18.23 tok/s@512 / 12.80 tok/s@128K；DFlash2 视觉核查 71.85（56/75 draft 接受） | 321.96 tok/s@16K / 234.64@128K；TTFT 559.61 s@128K | Fixed Quality Suite v1 50/50（math 20/20、code 10/10、IF 10/10、tool 5/5、32K 针 5/5） | 30.029 GB RSS@1M；KV 13,390 MiB@1M（494 MiB@32K） | L1:统一内存·Apple / L2:Q4_K·4-bit / L3:llama.cpp | [pratikgx](https://huggingface.co/datasets/pratikgx/muse-glimmer-15-30b-m5-pro-mac-mini-bench) |
| Apple Mac（oMLX pinned build） | avifenesh glimmer15-mac-recipe（pinned oMLX） | 4-bit | 64K | 中位 17.4 tok/s（5 轮 session） | 冷读首 token 163s / 次轮 2.08s @64K | 64K 冷/热对比；pinned 构建版本见 README | — | L1:统一内存·Apple / L2:Q4_K·4-bit / L3:MLX | [avifenesh](https://github.com/avifenesh/glimmer15-mac-recipe) |
| Apple M5 Pro Mac mini 64GB（MLX 4-bit） | MLX 4-bit（同作者三构建横评） | MLX 4-bit（Meta QAD INT4） | 512 / 128K，KV 满 1M | 14.97 tok/s@512 / 12.07 tok/s@128K | 285.36 tok/s@16K / 231.07@128K；TTFT 567.74 s | Fixed Quality Suite v1 50/50（与 llama.cpp/8-bit 同为满分） | 28.851 GB MLX active@1M；磁盘 16.506 GB | L1:统一内存·Apple / L2:INT4-QAT·4-bit / L3:MLX | [pratikgx](https://huggingface.co/datasets/pratikgx/muse-glimmer-15-30b-m5-pro-mac-mini-bench) |
| Apple M1 Mac mini 16GB | MLX + 自写 Metal kernels + DFlash-2 | 选择性 EXL3：12 层 4-bit + 40 层 3-bit（DGX Spark 校准 gate/up） | 短提示；16K 检索 | 13 短提示三遍 10.21 tok/s；DFlash2 10.51（基线 4.56）；16K 检索 6.81 tok/s（首 token ~10 分钟） | — | ⚠ DFlash2 与基线 token 序列完全一致（5 提示） | 16GB 统一内存内 | L1:统一内存·Apple / L2:UD-Q·3-bit / L3:MLX | [atbender](https://github.com/atbender/glimmer-1.5-16gb-mac) |
| Apple M5 Pro Mac mini 64GB（MLX 8-bit） | MLX 8-bit（同作者三构建横评） | MLX 8-bit oQ8e（~8.98 bpw，社区重打包） | 512 / 128K，KV 满 1M | 9.83 tok/s@512 / 8.61 tok/s@128K（预热更慢，但 prefill 最快） | 398.12 tok/s@16K / 333.39@128K；TTFT 393.49 s（比 4-bit 早 174 s 出首 token） | ⚠ Fixed Quality Suite v1 50/50；8-bit 未带来质量提升 | 43.651 GB MLX active@1M；磁盘 33.441 GB | L1:统一内存·Apple / L2:oQ8e·8-bit / L3:MLX | [pratikgx](https://huggingface.co/datasets/pratikgx/muse-glimmer-15-30b-m5-pro-mac-mini-bench) |
| Apple M5 Ultra 96GB（64 核 GPU，macOS 27.2） | ExecuTorch a1430ab + Helion 核（muse-inference 0.1.0rc6） | INT4 QAD / Q8_0 | 32K | INT4 Helion 67.2 @32k（vs 无核 41.1）；Q8_0 78.9 @32k | 2,010 @32K | 12/12 coding 正确；峰值 RAM INT4 17.9GB vs Q8_0 36.3GB | 17.9 GB（INT4） | L1:统一内存·Apple / L2:INT4-QAT·4-bit / L3:muse-inference·llama.cpp | [pytorch/executorch issue #…](https://github.com/pytorch/executorch/issues/27085) |

#### 服务器（9 条）

| 硬件 | 引擎 | 量化 | 上下文 | 解码 tok/s | Prefill | 质量 / 条件 | 显存 | 三层标签 | 来源 |
|---|---|---|---|---|---|---|---|---|---|
| NVIDIA DGX Spark GB10 128GB（sm_121，SLOTS=4） | rexl3-serve（REXL3 SAGE EXL3 引擎，DFlash-2 draft） | SAGE-REXL3 4.38 bpw + DFlash-2 4.00 bpw（262K Q4 KV） | 262K（Q4 KV） | 160.23 单流（wall 157.62）；C=2 greedy 73.48 / C=4 129.12；sampled 81.45 / 105.62 | cold FP8：1,081 @2K / 1,366 @8K / 1,227 @32K / 1,073 @64K / 894 @128K | SixCat v0.9.0 challenge-v2 64K：80.83%（97/120）、0 幻觉；SAGE 4.38bpw vs BF16 top-1 95.92% / KLD 0.0290 | 权重 16.31 GiB（4.38 bpw）+ drafter 1.65 GiB | L1:服务器·NVIDIA / L2:EXL3·4-bit / L3:REXL3 | [vcruz305 SAGE-REXL3 recipe](https://github.com/vcruz305/Meta-Muse-Glimmer-1.5-SAGE-REXL3-recipe) |
| NVIDIA A100（官方） | Meta muse-inference（blog 官方表） | INT4/NVFP4 QAT | 128/512/2K/8K/32K/128K | 218.8 / 216.7 / 212.3 / 202.1 / 175.3 / 114.9 tok/s | 3.2K / 5.1K / 5.4K / 5.2K / 4.7K / 3.4K tok/s | 数据中心参考 | — | L1:服务器·服务器卡 / L2:INT4-QAT·4-bit / L3:muse-inference | [Meta 官方博客](https://research.meta.ai/blog/muse-glimmer-1-5) |
| AMD MI300X（官方，AMD 桌面代理） | Meta muse-inference（blog 官方表） | INT4/NVFP4 QAT | 128/512/2K/8K/32K/128K | 160.0 / 159.8 / 144.3 / 134.7 / 117.8 / 81.1 tok/s | 2.3K / 2.9K / 3.1K / 2.9K / 2.3K / 1.1K tok/s | 官方注明 MI300X 作为 AMD 桌面 GPU 代理 | — | L1:服务器·AMD / L2:INT4-QAT·4-bit / L3:muse-inference | [Meta 官方博客](https://research.meta.ai/blog/muse-glimmer-1-5) |
| Google Colab TPU v6e-1（Trillium，31.24GiB） | trillengine（Maya+Basalt+vLLM-TPU 综合） | INT4（100% all-in-HBM） | — | 64.7 单流（15.45ms/tok）；Astra Tree M32 521.7 math / DFlash M16 506.5 JSON | — | 100% 输出一致（math/code/JSON/explanation）；20× vs naive；⚠ 8,579 聚合不计单流 | 16.7 / 31.24 GiB | L1:服务器·TPU / L2:INT4-QAT·4-bit / L3:muse-inference | [novagwamrtx-hub/trillengin…](https://github.com/novagwamrtx-hub/trillengine) |
| NVIDIA DGX Spark GB10（128GB 统一内存，BF16） | vLLM 0.35.0（BF16 权重） | BF16 | — | 17–22（带 drafter）/ 4.3（无 drafter） | — | 同 greedy 测试 drafter 4× 提速；NVFP4 构建在 vLLM 0.35.0 加载失败 | ~74 GB serving | L1:服务器·NVIDIA / L2:BF16·FP / L3:vLLM | [janaavula](https://github.com/janaavula/Muse-Glimmer-1.5-DGX-Spark) |
| Ascend 950PR 128GB HiBL（arch35，1×） | SGLang NPUGraph + TileLang 核 | BF16 / 在线 MXFP8 | 长 SWA 3,048 tok | BF16 27.16 / BF16+DFlash 131.57 / MXFP8+DFlash 258.75（peak 374.2） | — | GSM8K 10/10；greedy parity EXACT；c=32 聚合 899.84 | 128 GB HiBL | L1:服务器·NPU / L2:BF16·混合 / L3:SGLang | [sgl-project/sglang issue #…](https://github.com/sgl-project/sglang/issues/59629) |
| NVIDIA DGX Spark GB10（NVFP4 + DFlash-2） | vLLM + Meta 官方 DFlash-2 drafter | NVFP4 QAT | — | 无 drafter 14.7 → DFlash-2 15 draft 44.7–45.4（~3.1×）；8 draft 35.7 | — | 每提示 34（prose）–77（code）；平均接受 2–4 token/step；GB10 带宽 ~273 GB/s | 17 GB NVFP4 权重 | L1:服务器·NVIDIA / L2:NVFP4·4-bit / L3:vLLM | [abhishek085](https://github.com/abhishek085/Muse-Glimmer-1.5-30B-DGX-Spark) |
| NVIDIA DGX Spark GB10（多会话 agent） | spark-muse-recipe（ Atlantis 引擎） | NVFP4 | ~90K | 1 会话 53 / 4 会话 26–28 / 8 会话 19 each | — | 对比 baseline 1 会话 29–38、4 会话 17–18；8 会话 baseline 不支持（4 slots） | — | L1:服务器·NVIDIA / L2:NVFP4·4-bit / L3:vLLM | [edihasaj](https://github.com/edihasaj/spark-muse-recipe) |
| 官方基准（AA Intelligence Index v5.0.2） | Meta 官方评测（xhigh 推理强度） | BF16 原权重 | — | —（质量分） | — | AA 智能指数 34；DeepSWE v1.1 74.1；Terminal-Bench 4.1 34.9；AutomationBench 65.0；每任务输出 66.2K token | BF16 59.6 GB + 草稿 5.5 GB | L1:服务器·服务器卡 / L2:BF16·FP / L3:vLLM·SGLang | [Meta 官方模型卡](https://huggingface.co/meta-models/Muse-Glimmer-1.5-30B) |

#### 多卡（3 条）

| 硬件 | 引擎 | 量化 | 上下文 | 解码 tok/s | Prefill | 质量 / 条件 | 显存 | 三层标签 | 来源 |
|---|---|---|---|---|---|---|---|---|---|
| 2× RTX 3090 24GB（NVLink，240W，TP2） | vLLM PR #75696 + glimmer_q4 插件 + Triton attn | Meta fractional INT4（glimmer_q4 W4A8 Triton） | 262,144/请求；KV 池 1,683,882 token | code 553 tok/s@C1 / 854@C16；tool 524；prose 129@C1 / 281@C16 | 8K 2,461 / 32K 2,163 / 100K 1,568 / 200K 1,060 tok/s；TTFT 0.12 s（短） | 提示套件 27/28 通过；8K–200K 针 6/6 命中；草稿接受 code 66% 中位 | 每卡最高 22.6 / 23.6 GiB | L1:多卡·NVIDIA / L2:INT4-QAT·4-bit / L3:vLLM | [tonyd2wild](https://github.com/tonyd2wild/Muse-Glimmer-1.5-30B-vLLM-2x-RTX3090) |
| 2× RTX 3090 24GB（NVLink，TP2，prefill 档） | vLLM PR #75696 + glimmer_q4，TIER=prefill | Meta fractional INT4 + BF16 KV（FlashAttention） | 262,144；KV 池 1,032,204 token | code 387 tok/s@C1 / 844@C16（另一路其他流量干扰） | 100K 首 token 48.1 s（2,146 tok/s）；8K 2,690 / 32K 2,556 tok/s | 针 4/4（8K–100K）；长文档单任务最快档 | 每卡 ~22.6 GiB | L1:多卡·NVIDIA / L2:INT4-QAT·4-bit / L3:vLLM | [tonyd2wild](https://github.com/tonyd2wild/Muse-Glimmer-1.5-30B-vLLM-2x-RTX3090) |
| 2× RTX 3090 24GB（NVLink，layer split） | llama.cpp master a4e65a86 + PR #35153/#35154 | Meta INT4 QAT Q4_K GGUF（无损重打包，19.2 GB 全套） | 1,048,576 KV 池 / 8 slot；单请求 262,144 | tool 259/260 · code 231/215 · reasoning 189 · prose 88 tok/s；3 流聚合 code 320 | 16K 1,652 / 46K 1,689 tok/s；TTFT 10 s@16K | 80K 针命中；视觉 OCR→JSON/形状计数/多图、并行/嵌套工具调用通过 | 19,964 + 17,258 MiB；global KV q4_1 仅 4.06 GiB@1M（f16 为 13.0 GiB） | L1:多卡·NVIDIA / L2:Q4_K·4-bit / L3:llama.cpp | [tonyd2wild llama.cpp 仓](https://github.com/tonyd2wild/Muse-Glimmer-1.5-30B-2x-RTX3090) |

## TL;DR

- **32GB 单卡选 RTX 5090 INT4 + DFlash2**：官方 271.8 tok/s @128 输入，128K 输入仍有 182.7（[Meta 博客](https://research.meta.ai/blog/muse-glimmer-1-5)）。
- **DFlash-2 收益看场景**：草稿接受 code 45–51% / tool 57–61% / prose 仅 12–14%，code 从 88 提到 215 靠的是代码类高重复（[tonyd2wild](https://github.com/tonyd2wild/Muse-Glimmer-1.5-30B-2x-RTX3090)）。
- **1M 上下文的关键是 KV 量化**：13 个全局层用 q4_1，1M KV 仅 4.06 GiB（f16 为 13.0 GiB），两张 3090 装得下（[tonyd2wild](https://github.com/tonyd2wild/Muse-Glimmer-1.5-30B-2x-RTX3090)）。
- **Mac 上 llama.cpp Q4_K 最快**：M5 Pro 64GB 18.23 tok/s @512，三构建（llama.cpp / MLX 4-bit / MLX 8-bit）都跑满 1M KV 且质量套件 50/50（[pratikgx](https://huggingface.co/datasets/pratikgx/muse-glimmer-15-30b-m5-pro-mac-mini-bench)）。
- **Unsloth UD-Q4_K_XL 170 tok/s @RTX 5090**：15.69 GB，99.90% 权重精确匹配 Meta QAT checkpoint；UD 13 档 Top-1 88.87–98.60%（[Unsloth](https://unsloth.ai/docs/models/muse-glimmer)）。
- **官方 AA 智能指数 34 / DeepSWE 74.1**：17 项评测 15 项最优；每任务输出 66.2K token，比 Qwen4-35B-A3B（205.1K）省 68%（[Meta 模型卡](https://huggingface.co/meta-models/Muse-Glimmer-1.5-30B)）。
- **Apache 2.0**：权重与推理引擎 muse-inference 均开源，可商用。
- **社区一手实测覆盖 7 类平台**（75 条，五轮收录）：NVIDIA / Apple / AMD / Intel / 昇腾 NPU / Google TPU / 服务器卡。代表值：RTX 5090 NVFP4 满 1M 341–376（[mxfp0](https://github.com/mxfp0/Muse-Glimmer-1.5-30B-NVFP4-RTX-5090)）、RTX 5090 CUDA 原生 428（[filliptm](https://github.com/filliptm/muse-glimmer-cuda)）、V100 16GB 满血 DFlash 331（[VoltaXceed](https://github.com/wjsghk7664/VoltaXceed-Dense)）、Intel Arc B70 DFlash 98（[mjsabby](https://github.com/mjsabby/muse-glimmer-intel-serve)）、昇腾 950 NPU 258.8（[SGLang](https://github.com/sgl-project/sglang/issues/59629)）、Google TPU v6e-1 64.7（[trillengine](https://github.com/novagwamrtx-hub/trillengine)）、M5 Ultra Helion 67.2（[executorch](https://github.com/pytorch/executorch/issues/27085)）——详见 [第一轮](assets/community/github-2026-12-19/README.md) / [第二轮](assets/community/github-2026-12-19b/README.md) / [第三轮](assets/community/github-2026-12-20/README.md) 社区档案。

**常见叫法 / Aliases**（便于搜索）：

| 写法 | 说明 |
| --- | --- |
| `Muse-Glimmer-1.5-30B` | 官方 Hugging Face 仓库名（BF16 全精度） |
| `Muse Glimmer 1.5` | 官方产品名（Meta Superintelligence Labs） |
| `Muse-Glimmer-1.5-30B-GGUF` | 官方 GGUF（INT4 Q4_K + mmproj + DFlash-2 drafter） |
| `Muse-Glimmer-1.5-30B-NVFP4` | 官方 NVFP4 QAT（Blackwell） |
| `Muse-Glimmer-1.5-30B-INT4` | 官方 INT4 QAT（引擎作者用，非直接加载） |

### 关键图表：作者与社区实测

各档精度代价见第 2 节；跨模型质量对比见上方全景图与 [选型对决器](assets/decision.html)。以下 8 张图与姊妹仓的图表排布一致，数据来自本仓收录的 75 条一手实测（Meta 官方 / Unsloth / pratikgx / tonyd2wild 及 14 个社区仓，逐条见 [完整明细](#完整明细全部-65-条按档位分组档位内按代表速度降序)）。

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

- 姊妹基准仓：[qwen4-35b-a3b-benchmarks](https://github.com/lifeidle/qwen4-35b-a3b-benchmarks) · [mistral-5-nano-nemochonk-95b-benchmarks](https://github.com/lifeidle/mistral-5-nano-nemochonk-95b-benchmarks) · [llm-quant-benchmarks](https://github.com/lifeidle/llm-quant-benchmarks) · [qwen4-27b-flash-air-forecast](https://github.com/lifeidle/qwen4-27b-flash-air-forecast)

- 项目文档：[项目总结](assets/PROJECT_SUMMARY.md) · [AI 交接文档](assets/HANDOFF.md)
- [Meta 官方模型卡](https://huggingface.co/meta-models/Muse-Glimmer-1.5-30B)（架构、基准表、AA 指数、量化方案、Artifacts）
- [Meta 官方博客](https://research.meta.ai/blog/muse-glimmer-1-5)（5 设备 × 6 长度的 prefill/decode 表、量化对比、硬件档位）
- [GETTING_STARTED.md](https://huggingface.co/meta-models/Muse-Glimmer-1.5-30B/blob/main/GETTING_STARTED.md)（8 个仓库、引擎命令、采样参数）
- [Unsloth 官方文档](https://unsloth.ai/docs/models/muse-glimmer)（UD v3.1 13 档 Top-1/KLD、INT4 QAT 分析、drafter 精度）
- [pratikgx 一手数据集](https://huggingface.co/datasets/pratikgx/muse-glimmer-15-30b-m5-pro-mac-mini-bench)（M5 Pro 三构建原始数据）
- [tonyd2wild vLLM 配方](https://github.com/tonyd2wild/Muse-Glimmer-1.5-30B-vLLM-2x-RTX3090) · [llama.cpp 配方](https://github.com/tonyd2wild/Muse-Glimmer-1.5-30B-2x-RTX3090)
- 社区档案逐项照录与 caveat：`assets/community/meta-official/` · `assets/community/unsloth/` · `assets/community/pratikgx-apple/` · `assets/community/tonyd2wild-3090/` · `assets/community/github-2026-12-19/` · `assets/community/github-2026-12-19b/` · `assets/community/github-2026-12-20b/` · `assets/community/github-2026-12-20c/`

- 2026-12-19：首图改为三仓共用的「本地量化选型统一基线」（X=GGUF 体积、Y=AA 综合分归一 × 逐档 Top-1 推测跑分，六模型同尺）；新增 19 条 GitHub 社区一手实测（RTX 4090/3090/5090M/V100、DGX Spark 单/双卡、M2 Pro/M1 mini/M5 Ultra、RDNA3/Strix Halo），矩阵 13→32 条。
- 2026-12-19（深夜）：二轮多关键词深挖 GitHub repo/issue/PR + Hugging Face，新增 18 条一手实测——**首次覆盖 Intel Arc（B65/B70）与昇腾 Ascend 950 NPU 平台**，并补 RTX PRO 6000/5000、5090 NVFP4 满 1M、V100 16GB 单卡满血、2×/4×3090 Full BF16、M5 Ultra Helion 等新配置；首图算法同步姊妹仓最新口径（AA 六项分项几何平均）；首屏精简为「一图一说明」三步选型、移除与首图重复的选型全景图。矩阵 32→50 条。
- 2026-12-20：三轮 `pushed:>=12-19` 补扫，新增 15 条一手实测——**首次覆盖 Google TPU v6e-1**，并补 Intel Arc B70 SYCL、CMP 170HX、AMD 8060S/Strix Halo、Windows glimmer-turbo、Mac oMLX/Pulsar、DGX Spark 多会话、2×3090 NVFP4 等；仓库 About（description/topics/homepage）全面改为 Muse Glimmer 1.5 模型与搜索关键词，清除原 27B 遗留。矩阵 50→65 条。
- 2026-12-20：新增交互式首图 `assets/unified/local-quant/interactive.html`（三仓共用一套、各自内嵌本仓数据）——视图①六模型量化对比，点本仓主模型圆点进视图②逐档逐机构保真度选档，可按机构/位宽/体积/保真度筛选、选档表可排序；不同机构只比相对满血保持率。首页首图区文字再精简，静态图降为离线兜底。

- 2026-12-20（四轮）：新增 6 条一手实测（66–71）——RTX PRO 6000 Blackwell 96GB SGLang Wave 11 NVFP4 KV（low 422.9 / high 342.7，64K 预填 13,788）、Apple M5 Max Splax（coding 146.8–161.3、structured 184.1）、DGX Spark SAGE-REXL3 4.38bpw（160.23 tok/s）、Apple M2 Pro 32GB MLX NVFP4 + DFlash-2（10.42→12.70）、Tenstorrent Blackhole p150a TTNN（code 40.21 / 16K 57.97）、Apple M4 Max oQ5e（19.74 gen tps）。矩阵 65→71 条；引擎 5→8（Splax / REXL3 / TTNN）、量化族 7→11、新增 Tenstorrent 平台。

- 2026-12-20（五轮）：再补 4 条社区一手实测（72–75）——RTX 3090 llama.cpp b13413 UD-IQ4_XS + DFlash-2（short_code 576 low / 667 off；98K 预填 6,814）、RTX PRO 6000 Max-Q 96GB TensorFold NVFP4 W4A4 + DFlash-2（中位 75.73→145.86，1.93×；⚠ 自定 pack）、M5 Max 128GB Metal 4 GGUF 服务器（预填 660–960；drafter 下 38–156 代码）、2×RX 7900 XTX INT4 TP2 fork（C++ 130.37 / 韩文 prose 39.30→46.95；128K 57.91/124.92）。矩阵 71→75；引擎 8→10（TensorFold / Metal 4）；量化族 11→12。

> 数据核对时间：2026-12-20。引擎和量化档更新很快，引用数字请以链接原文为准。⚠️ 峰值（短提示 + 投机解码）不等于常规解码速度；聚合吞吐（多并发）不与单流混排；不同机构的保真度参考对象不同（BF16 vs QAT checkpoint），不可横比。
