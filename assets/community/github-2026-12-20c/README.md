# 社区一手档案 · 2026-12-20（第五轮，记录 72–75）

| 记录 | 来源 | 硬件 / 引擎 / 量化 | 关键数据 | 备注 |
|---|---|---|---|---|
| 72 | [sayomiyori/glimmer15-lab](https://github.com/sayomiyori/glimmer15-lab) | RTX 3090 24GB · llama.cpp b13413 · UD-IQ4_XS + DFlash-2 n-max16 · KV q8_0 | short_code 576（low）/ 667（off）；HumanEval 墙钟 515 / 574；预填 6,814 @98K | reasoning low；3-run；原始 TSV 在仓内 |
| 73 | [rluisr/...tensorfold-receipe](https://github.com/rluisr/Muse-Glimmer-1.5-30B-tensorfold-receipe) | RTX PRO 6000 Max-Q 96GB · TensorFold CUDA · NVFP4 W4A4 + DFlash-2 | 6 题中位 75.73 → 145.86 tok/s（1.93×）；24 翻译 33.976→22.942 s | ⚠ 自定 NVFP4 W4A4 权重 |
| 74 | [timtaranov/...-metal](https://github.com/timtaranov/muse-glimmer-1.5-30B-metal) | M5 Max 128GB · 自研 Metal 4 · GGUF UD-Q4_K_XL / Q8_0 / IQ2_XXS + Q8 drafter | 预填 660–960；带 drafter 生成 38–156；无 drafter 17–30 | chat API, reasoning low；无质量评测 |
| 75 | [ushotmireal/muse-glimmer-rdna3](https://github.com/ushotmireal/muse-glimmer-rdna3) | 2×RX 7900 XTX 24GB · llama.cpp fork TP2 (ROCm 10.0) · INT4 + 自适应 DFlash | C++ 130.37；韩文 prose 46.95（固定 39.30）；128K 57.91 / 124.92 | 256K；输出 300–368 token 后分歧 |
