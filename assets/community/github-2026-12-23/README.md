# 社区一手档案 · 2026-12-23（第八轮，记录 89–95）

| 记录 | 来源 | 硬件 / 引擎 / 量化 | 关键数据 | 备注 |
|---|---|---|---|---|
| 89 | [L4TN/muse-glimmer-5060ti](https://github.com/L4TN/muse-glimmer-5060ti) | RTX 5060 Ti 16GB · Betelgeuse Glimmer · GSQ-RCO IQ3_XXS + DFlash-2 | code 113 / reasoning 82 / prose 35 @256K | PCIe 3.0 x8；Meta DeepSWE v1.1 xhigh 74.1% |
| 90 | [kea9997/QALT](https://github.com/kea9997/QALT) | RTX 5090 Laptop 24GB · QALT v1.8.0 · 官方 NVFP4 + DFlash-2 | 100 请求 pooled 169.09（自然停止 100/100）；4K decode 183.2；262K 125.4 | exact checks 19/19；同仓 2×3090 均 195.4 |
| 91 | [AdrianBinDC/Muse-Glimmer-1.5-30B-NVFP4-SGLang-DGX-Spark](https://github.com/AdrianBinDC/Muse-Glimmer-1.5-30B-NVFP4-SGLang-DGX-Spark) | DGX Spark GB10 · SGLang + DFlash-2 · 官方 NVFP4（BF16 KV） | C1 49.7 / C4 164.4 / C8 聚合 300.0；预填 1,478.2 @22.7K | 1M 上下文、717,820-token KV 池；0 错误 |
| 92 | [nexuslinkproductions/Muse-Glimmer-1.5-30B-YURI-1M](https://github.com/nexuslinkproductions/Muse-Glimmer-1.5-30B-YURI-1M) | RTX 3090 24GB · Strata v0.2.38 YURI-1M · IQ2_XS/IQ3_XXS + KVQSA v2 | 1M 纯 VRAM 14.34 GiB：136.3 greedy / 334.3 code-edit 突发；IQ3_XXS 419.8 突发；256K 441.1 | 50/50 Refusal-50；math/code/logic 全过 |
| 93 | [OrtariaCore/Glimmer-3090](https://github.com/OrtariaCore/Glimmer-3090) | RTX 3090 24GB · Glimmer-3090 CUDA 调优 · Unsloth GGUF + DFlash2 | 8K 107.9 / 32K 112.4 / 128K 124.4；预填 2,408 @8K（+57%） | Meta 推荐采样；对 llama.cpp 基线 +14–26% |
| 94 | [ruuts/muse-glimmer-1.5-r9700](https://github.com/ruuts/muse-glimmer-1.5-r9700) | Radeon AI PRO R9700 32GB · patched HIP（f16 KV） · Q4 + DFlash-2 + Vision | code 中位 130.09 / 峰 178.11（Vulkan 67.84）；混合 chat 63.05 | step 81.5→44.02 ms；256K 峰值 23.78 GiB |
| 95 | [kazuho/citri-museglimmer15-rx7900xtx](https://github.com/kazuho/citri-museglimmer15-rx7900xtx) | RX 7900 XTX 24GB · Citri Vulkan · INT4（15.69 GB）+ DFlash2 | Python DFlash2 143.24（无草稿 42.92）；English 103.71（无草稿 42.90） | Strata 冻结提示词对照；视觉投影开启 |
