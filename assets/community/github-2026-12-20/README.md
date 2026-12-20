# 社区一手实测档案 · 第三轮（2026-12-20）

> 本轮用 `pushed:>=2026-12-19` 的 GitHub 仓库搜索 + 多关键词补扫，照录作者 README 的一手实测，每条附来源。新增 **Google TPU** 平台，并补 Intel Arc B70 SYCL、CMP 170HX、AMD 8060S/Strix Halo、Windows 构建、Mac oMLX/Pulsar、DGX Spark 多会话、2×3090 NVFP4 等新配置。聚合站数字不收。

## 全新平台

- **[novagwamrtx-hub/trillengine](https://github.com/novagwamrtx-hub/trillengine)** — 单芯片 **Google Colab TPU v6e-1（Trillium，31.24 GiB HBM2e）**：Muse 1.5 INT4 + DFlash-2，100% 权重在 HBM，单流 decode **64.7 tok/s**（15.45 ms/tok，20× vs naive）；Astra Tree M=32 521.7 tok/s math、DFlash-2 M=16 506.5 JSON；⚠ 8,579 AGG @B512 为聚合，不进单流。Math/Code/JSON/Explanation 100% 输出一致。
- **[mjsabby/muse-glimmer-intel-serve](https://github.com/mjsabby/muse-glimmer-intel-serve)** — **2× Intel Arc Pro B70（SYCL/Level-Zero）**：BF16 纯 decode 18.37 tok/s、prefill 2,442 @2K；加 Q8 DFlash-2 assistant 后 code **98**、list 157、story 22 tok/s。12 项 oracle 测试全过。

## NVIDIA 新配置

- **[kprinssu/muse-glimmer-170hx](https://github.com/kprinssu/muse-glimmer-170hx)** — **CMP 170HX 80GB（GA100 sm80，175W）**：W8A8 INT8 / LiberShift / FP8 对比；Recipe C1 **40.1**（BF16 20.9）、C4 147.6、C16 459.3、C32 685.9；prefill 3,992 @8K（175W 功耗受限，BF16 GEMM）。
- **[guilhermedemelocabral/muse-glimmer-1.5-int4-vllm-ampere](https://github.com/guilhermedemelocabral/muse-glimmer-1.5-int4-vllm-ampere)** — 单张 RTX 3090 vLLM INT4 变体质量/速度全表：Meta INT4 plugin prose 79 / code 324；INT4-vLLM prose **95** / code **333**（Top-1 90.21% vs BF16，GSM8K 0.9727）；INT4-Hybrid、W4（Top-1 92.67%）；3.2M KV pool；⚠ C4 聚合 206–210 非单流。PT-BR 多语言 perplexity 也测。
- **[ApatheticMioz/glimmer-turbo-win](https://github.com/ApatheticMioz/glimmer-turbo-win)** — Windows 11 原生 glimmer-turbo（RTX 3090）：code 198–199（low effort）、math 190–214、prose 122–139；冷针 **512,997-token** 提示仍 73.2 tok/s，secret 在 reasoning 中复现；prefill 1,240 @32K / 962 @126K / 587 @513K。
- **[abhishek085/Muse-Glimmer-1.5-30B-DGX-Spark](https://github.com/abhishek085/Muse-Glimmer-1.5-30B-DGX-Spark)** — DGX Spark NVFP4 + 官方 DFlash-2：无 drafter 14.7 → 15 draft **44.7–45.4**（~3.1×）；8 draft 35.7；per-prompt 34（prose）–77（code）。
- **[edihasaj/spark-muse-recipe](https://github.com/edihasaj/spark-muse-recipe)** — DGX Spark 多会话 agent：~90K 上下文 1 会话 53、4 会话 26–28 each、8 会话 19 each（baseline 4 会话 17–18、8 会话不支持）。
- **[LogosIsLife/muse-1.5-nvfp4-2x3090](https://github.com/LogosIsLife/muse-1.5-nvfp4-2x3090)** — 2× RTX 3090 NVFP4：结构化 300+ 单流（tool 337 / SQL 322 / code 314 / math 311 / JSON 301），prose 181；⚠ 8 流聚合 ~520 非单流；515K 提示下降 16 tok/s。
- **[lulakien/muse-glimmer-1.5-30b-rtx3090](https://github.com/lulakien/muse-glimmer-1.5-30b-rtx3090)** — 1–2× RTX 3090 llama.cpp Q4_K + 1M KV：code 144–269；1M 深度 decode 196（accept 5.1）；冷 prefill 971s（~1,030 tok/s）；needle 3/3。
- **[bgeneto/muse-glimmer-3090](https://github.com/bgeneto/muse-glimmer-3090)** — RTX 3090 262.5W 限功耗：code ~113 单流 / ~176 聚合@3 流；两次 Q4_K 单流 88.2 / 106.9（±10% run-to-run）。
- **[WhizzleWhizzle/whizzfer](https://github.com/WhizzleWhizzle/whizzfer)** — Whizzfer 引擎（官方 NVFP4 + DFlash-2）：单流 **183**；tool calls 183.1、123K warm 127.6（99.98% prefix hit）、123K cold 116.6（3/3 needle）；1.25–1.90× vs baseline。

## AMD / Apple

- **[olishoc/Muse-Glimmer-1.5-8060s-Optimisation](https://github.com/olishoc/Muse-Glimmer-1.5-8060s-Optimisation)** — Windows 11 + Radeon 8060S（gfx1151，ROG Flow Z13 93W）W4A4 prefill patches：code 72.2→77.8、prose 21.3→26.4；prefill +16–28%（680 @2K）；11/11 SHA-256 精确 vs 无 drafter；128K 多轮 67.5 vs 12.6。
- **[snailbrainx/muse-glimmer-1.5-strix-halo](https://github.com/snailbrainx/muse-glimmer-1.5-strix-halo)** — Strix Halo（gfx1151）prefill 优化：673 @2K / 654 @8K / 628 @16K / 596 @28.8K（2.01–2.41× vs upstream）；单用户 decode lists 155.1 / code 64.1 / prose 34.7；长上下文 39.1–50.3。
- **[avifenesh/glimmer15-mac-recipe](https://github.com/avifenesh/glimmer15-mac-recipe)** — Mac pinned oMLX 构建：64K 冷首 token 163s / 次轮 2.08s；5 轮 session 中位 17.4 tok/s。
- **[loopai-hq/pulsar](https://github.com/loopai-hq/pulsar)** — Pulsar 1.4.0（2026-12-19 新增 Muse 1.5）：M5 Max chat 72–121 / code edits 145–156 tok/s（Meta 官方同卡 50–55.6 对照）。

## 口径说明

- ⚠️ 聚合吞吐（8,579 AGG、C4/C8/C16/C32、多流、multi-session）单列，不进单流区间。
- ⚠️ 内核优化 A/B（trillengine 20×、8060S +16–28%、Whizzfer 1.25–1.90×）是对照增益，不当整模型常规速度。
- 各来源提示词/KV 精度/reasoning 档位/采样不同，比较看「质量/条件」列；严格横比见 [BENCHMARKS](../../BENCHMARKS.md)。
