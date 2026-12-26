# 社区一手档案 · 2026-12-26（第十一轮，记录 117–124）

| 记录 | 来源 | 硬件 / 引擎 / 量化 | 关键数据 | 备注 |
|---|---|---|---|---|
| 117 | [Thejuampi/tj-rdna4-hip](https://github.com/Thejuampi/tj-rdna4-hip) | AMD Radeon RX 9070 XT 16GB · tj-rdna4-hip · ISTA GSQ-RCO IQ3_XXS | code/edit 237–384（DFlash-2，lossless exact）；raw decode 40.9 | 零 PCIe spill；12.84 GiB VRAM @80K；verify16 28.8 ms（30.4 ms @16K） |
| 118 | [1picassoai/orochi](https://github.com/1picassoai/orochi) | NVIDIA RTX 5070 Ti 16GB · OROCHI · 官方 INT4-Q4_K | 60.9（4.7K 真实代码，无投机解码） | 52/52 层 100% GPU，0 CPU tail，0 2-bit 权重，0 VUID 错误；8GB RTX 3070 同权重 27.0–29.1 |
| 119 | [NukeTorch/Muse-Glimmer-1.5-30B-4bit](https://github.com/NukeTorch/Muse-Glimmer-1.5-30B-4bit) | Apple M5 Max 64GB · NukeTorch · NukeTorch 自研 4-bit | 40 项编码任务均值 188.0（135–264；同表 145.8 / 108.2 / 76.3）；M4 Max 95.2 | thinking on，temperature 1.0；M4/M5 Mac，32GB 起 |
| 120 | [ricfulop/MIT-CBA-Glimmer15-Blood](https://github.com/ricfulop/MIT-CBA-Glimmer15-Blood) | Apple M5 Max 128GB · Blood 0.0.22+ · Meta 官方 INT4 GGUF + 256K paged INT4 KV + DFlash-2 | 50.6 纯解码 / 48.1 端到端（stock muse-inference 30.9，1.64×）；128 贪婪 46.39 | 128/128 bit-exact 贪婪投机一致；11.88 GiB 可在 16GB Mac 运行；8 客户端连续批处理 |
| 121 | [la6su/muse-glimmer-4060ti-bench](https://github.com/la6su/muse-glimmer-4060ti-bench) | NVIDIA RTX 4060 Ti 16GB · llama.cpp PR 35316 · ISTA GSQ-RCO IQ3_XXS + DFlash2 Q4_K / SoloSpec one-pass | DFlash-2 中位 62.34（响应中位 597 ms）；SoloSpec 28.83（901 ms）；顺序计数 180.42 | 28/31 正确率两模式一致；SoloSpec 省 1,596 MiB VRAM；首字 ~410 ms |
| 122 | [mrelmida/b580-xeserve-cookbook](https://github.com/mrelmida/b580-xeserve-cookbook) | 2× Intel Arc B580 12GB · xe-serve v0.18.0 · W4A8 QAT + DFlash-2 | 51.6–69.4（最高 86.8）；16K in/out 50.5；32K in/out 50.8 | 9.07/9.07 GiB 每卡（--no-vision）；PCIe x8/x16 同配置 ~120–165（scaled） |
| 123 | [fgroo/NoTensorStrata](https://github.com/fgroo/NoTensorStrata) | AMD Radeon RX 6800 16GB · NoTensorStrata · FQ4-hybrid + DFlash2 + BF16 MMVF | 59.2 @1.4K / 22.2 @15.2K；IQ2_XXS 备选 23.6 @15K（10.93 GiB） | Ryzen 7 5800X3D + 64 GB DDR4；64/64 stdio parity · 精确贪婪 BF16 MMVF parity |
| 124 | [bpx03/QEngine](https://github.com/bpx03/QEngine) | NVIDIA RTX 3090 24GB · QEngine 2.7 · GGUF 17.8 GB | 文本 160 / 代码 288；2 卡 243 / 411；3 卡 339 / 590 | 2026-12-24 实测；同仓支持 Mistral 5 Nano 与 Qwen4 多卡 |
