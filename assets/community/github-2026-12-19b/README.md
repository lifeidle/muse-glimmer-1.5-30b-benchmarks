# 社区一手实测档案 · 第二轮深挖（2026-12-19 深夜）

> 本档案照录第二轮「GitHub repo / issue / PR + Hugging Face」多关键词深挖核实的一手实测，逐项附来源 URL。每条数字来自作者自己的 README / issue / PR，聚合站不收、不与单流混排。与第一轮 `github-2026-12-19/` 并存。

## 新增平台（本轮首次覆盖）

### Intel Arc（Xe）
- **[SergiioB/xe-serve issue #209](https://github.com/SergiioB/xe-serve/issues/209)** — 1× Intel Arc Pro B65（20 Xe 核 / 30.3 GiB），INT4 QAT（`muse_glimmer` fractional_q4）+ INT4 KV，xe-serve 0.17.0-rc.1：串行 decode **29.19 tok/s**、DFlash-2 K15 **85.83 tok/s**（接受率 12–20%，另一测 67.09 中位）；prefill 13,299 tok @1,564 tok/s / 62,449 tok @1,069 tok/s；VRAM 19.4 GB used。非官方验证卡。⚠️ quick report 的 prompt-token 提取为 0，已按 C1 实测口径记录。
- **[nxtlvlyt/b-line PR #52](https://github.com/nxtlvlyt/b-line/pull/52)** — 1× Intel Arc Pro B70：prefill **1,370–1,410 tok/s @4K、1,302 @32K**，decode **23.7–25.3 tok/s**。

### Ascend NPU（昇腾）
- **[sgl-project/sglang issue #59629](https://github.com/sgl-project/sglang/issues/59629)** — 1× Ascend 950PR（arch35，128 GB HiBL，TP=1，NPUGraph，SGLang 日0 支持）：BF16 标准 **27.16 tok/s**，BF16+DFlash-2 **131.57**（峰 180.6），在线 MXFP8+DFlash-2（OPT 1–6，10 个 TileLang 核）**258.75 tok/s**（峰 374.2，GSM8K 10/10，greedy parity EXACT）；c=32 聚合 899.84 tok/s（非单流）。GSM8K/CodeGen 质量门全过。

## NVIDIA 新配置 / 新引擎

- **[thehenrylabsdev/muse-glimmer-1.5-benchmark](https://github.com/thehenrylabsdev/muse-glimmer-1.5-benchmark)** — Colab G4，RTX PRO 6000 Blackwell 96GB：llama.cpp INT4 Q4_K + DFlash-2 单流 decode **171.86 tok/s**（1024 coding sweep 207.39；effort low 峰值 207.4），Q8_0 48.2，vLLM BF16 25.2；聚合峰值 726.14 @C32（⚠️ 非单流）；32K BF16 36.66 @C4；prefill/TTFT/batch 全表在 README。
- **[mxfp0/Muse-Glimmer-1.5-30B-NVFP4-RTX-5090](https://github.com/mxfp0/Muse-Glimmer-1.5-30B-NVFP4-RTX-5090)** — 单张 RTX 5090 32GB、NVFP4 QAT、**满 1M 上下文**、vLLM + Triton 融合核：单流 decode T=1.0 prose 161 / reasoning 341–376（峰 433）/ code 256–296；T=0 prose 169 / reasoning 387；prefill 11.6K @1K、9.5K @32K、3.5K @346K；C4 聚合 818–878（246/流）。权重 17.43 GB + drafter 1.87 GB。
- **[filliptm/muse-glimmer-cuda](https://github.com/filliptm/muse-glimmer-cuda)** — RTX 5090 原生 C++20/CUDA/CUTLASS：DFlash-2 无损 decode **428.2 coding / 423.1 JSON**，5.39× vs M=1（79.5）；prefill 7,815 @512 / 8,951 @4K / 8,248 @12K；16/16 质量门、768/768 位精确。
- **[midagedev/bloomery PR #1390](https://github.com/midagedev/bloomery/pull/1390)** — RTX 5090 NVFP4 GEMV 注意力核：decode **31.9 → 82.2 tok/s**（+157.7%，depth 128；depth 4096 31.78 → 81.2），A/B 带置信区间 ±0.24。⚠️ 内核优化对照，非整模型常规跑分。
- **[TheInfamousJrod/muse-glimmer-1.5-30b-sm86-sm120-tuning](https://github.com/TheInfamousJrod/muse-glimmer-1.5-30b-sm86-sm120-tuning)** — 跨 sm86/sm120 全档位 tuning 表（每格带 quality gate vs BF16 gold）：4×3090 Full BF16 1M **220.6 R1** / 4-bit 1M **358.0 R1**；2×3090 4-bit 1M **345.4 R1**（56.9 tok/s/100W）；1×3090 4-bit 256K **227.8 R1**；2×5060 Ti 4-bit 512K **195.7 R1**；单张 5060 Ti 16GB 50 层 **54.9 R1**。长上下文 983K 仍 27.2 tok/s。
- **[wjsghk7664/VoltaXceed-Dense](https://github.com/wjsghk7664/VoltaXceed-Dense)** — 单张 Tesla V100 16GB（sm_70）原生 CUDA：VTQ_T4 4.125bpw + INT8 KV + DFlash-2 **100% 显内存放、0% offload**（14.87/15.51 GiB）；纯 AR 34.79–38.01，DFlash structured **331.11** / code 233.86 / prose 113.17；prefill 1,470.8 @4K、1,175.6 @32K。
- **[kukukalaz/llama-volta-glimmer](https://github.com/kukukalaz/llama-volta-glimmer)** — 2× V100-SXM2 32GB NVLink2 TP2、llama.cpp UD-Q4_K_XL + DFlash-2：code 191.1（峰 212.8）、reasoning 104.3、32K 254.0、128K 224.3；C2/C4 聚合 172.1/174.9。
- **[jbellis/nvblink](https://github.com/jbellis/nvblink)** — 异构多 GPU：2× RTX PRO B5000 + A4000 4GPU auto，output **320 tok/s**、uncached prefill 16,962 tok/s、117.21 turns/min；3 层前缀缓存命中 63–64%。
- **[joneswatw46/muse-30b-rtx5000](https://github.com/joneswatw46/muse-30b-rtx5000)** — RTX PRO 5000 72GB（SM120）NVFP4：two-turn coding decode 192.54 / 210.95；prefill 2,849/4,350；32K 针通过、近 1M 检索失败（TTFT 5→853s）。
- **[inordic/Muse-glimmer-1-5-RTX5090M-RTX4000](https://github.com/inordic/Muse-glimmer-1-5-RTX5090M-RTX4000)** — RTX 5090 Laptop / RTX 4000 三机对比：chat 76、agent 204、复制 512、读 36K 4,632 tok/s；prefill 1,653 @36K / 1,486 @83K。
- **[HemangKumawat/glimmer-lens](https://github.com/HemangKumawat/glimmer-lens)** — RTX 5070 Ti 16GB NVFP4（官方 ckpt，Basalt + Logit-Lens）：conv 63 / structured 227（接受 97.1%）/ prose 45；prefill 6,605 @16K；0% requant drift（仅 Meta 官方权重）。
- **[PlusTen-AI/Muse-Glimmer-1.5-TP1-2](https://github.com/PlusTen-AI/Muse-Glimmer-1.5-TP1-2)** — 1×/2× DGX Spark GB10（NVFP4，W4A4，GB10 专用核）：TP2 code 80.4 / JSON 84.3；TP1 code 47.2（1 agent）；TP2 4 并发 JSON 310.9 聚合（⚠️ 非单流）。
- **[janaavula/Muse-Glimmer-1.5-DGX-Spark](https://github.com/janaavula/Muse-Glimmer-1.5-DGX-Spark)** — 单 DGX Spark GB10 128GB BF16：带 drafter 17–22 tok/s、无 drafter 4.3（greedy 同测 4×）；NVFP4 构建在 vLLM 0.35.0 加载失败（需引擎补丁），已按实际 BF16 口径记录。

## Apple 新配置

- **[pytorch/executorch issue #27085](https://github.com/pytorch/executorch/issues/27085)** — Apple M5 Ultra 96GB（64 核，macOS 27.2）INT4 QAD + DFlash-2 + Helion 核：32K decode **67.2 tok/s**（无 Helion 核仅 41.1，+63.5%）；Q8_0 78.9 @32K；prefill 2,010 @32K；12/12 coding 正确，峰值 RAM INT4 17.9GB vs Q8_0 36.3GB。

## 口径说明

- ⚠️ 聚合吞吐（C4/C32/turns-per-min/多卡并行）单列，不进单流区间。
- ⚠️ 内核优化 A/B（bloomery、glimmer-lens 的部分数字）注明是对照值，不当整模型常规速度。
- 不同来源的提示词长度、KV 精度、reasoning 档位、采样参数各异，比较请看「质量/条件」列；严格横比见 [BENCHMARKS](../../BENCHMARKS.md)。
