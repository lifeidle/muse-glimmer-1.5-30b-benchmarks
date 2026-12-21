# 社区一手档案 · 2026-12-21（第六轮，记录 76–83）

| 记录 | 来源 | 硬件 / 引擎 / 量化 | 关键数据 | 备注 |
|---|---|---|---|---|
| 76 | [akiba-tokyo-jp/PS5-MuseGlimmer-1.5](https://github.com/akiba-tokyo-jp/PS5-MuseGlimmer-1.5) | PlayStation 5（GDDR6）· PS5-Vulkan/RADV 自研 · IQ4_XS + IQ3_XXS + IQ2_S/X 混合（imatrix） | JSON/代码 47.81–48.66；日语 28.65 / 27.19；推理 25.61；预填 148–166 | ⚠ 自混权重；Trunk 7.95 GiB 全驻 GDDR6，64K 上下文 |
| 77 | [MiaAI-Lab/Muse-Glimmer-1.5-DGX-Spark](https://github.com/MiaAI-Lab/Muse-Glimmer-1.5-DGX-Spark) | 1× DGX Spark GB10 · TensorFold · 官方 NVFP4 + DFlash-2 | C1 52.9 / C2 每流 49.8（聚合 88.9）/ C4 每流 42.9（聚合 153.9）；预填 4,996 @4K → 1,828 @256K | 官方 ModelOpt 权重；1M 上下文、FP8 分页 KV |
| 78 | [Theblackcat98/muse-glimmer-7900xt](https://github.com/Theblackcat98/muse-glimmer-7900xt) | RX 7900 XT 20GB（gfx1100）· llama.cpp + 11 补丁 · UD-Q3_K_XL + DFlash2 | code_g 99.60（+27.8%）/ tech_g 73.50；128K 49.94 / 220K 51.89；预填 898 @8K → 535 @220K | 峰值 18,602 MiB；KV q8_0/q4_0 混合 |
| 79 | [0xVirlx/muse-glimmer-1.5-rtx3060-12gb](https://github.com/0xVirlx/muse-glimmer-1.5-rtx3060-12gb) | RTX 3060 12GB · llama.cpp 自定义 sm_86 MMVQ 内核 · IQ3_XXS + ngram-mod | code greedy 162.20–202.71；prose 34.89–44.63；xhigh 24.52–24.85；tg128 23.68（+12.3%） | 256K；17/18 客观题；120K needle 3/3 |
| 80 | [vikesh-c/Muse-Glimmer-1.5-Splash-MacOS](https://github.com/vikesh-c/Muse-Glimmer-1.5-Splash-MacOS) | M5 Pro 48GB · Splash + 官方 DFlash 2 · 官方 INT4-Q4_K（int8 KV） | 单流 prose 54.8 / code 78.7；12 流聚合 232.7 / 264.6；预填 835 @4K → 441 @197K | 36 GiB 内存预算；256K；视觉开启 |
| 81 | [sub-net/chaOS-sn-mc-ampere](https://github.com/sub-net/chaOS-sn-mc-ampere) | RTX 3090 24GB · chaOS 裸机 Ampere 模块 · 官方 NVFP4 + DFlash-2 | wall 267.0（GPU 235.6）；预填 1,245 @4K / 1,145 @42K（+16% vs llama.cpp） | 4 活跃槽 + 3 前缀槽；VRAM 23,362/24,576 MiB |
| 82 | [iwht-rgen/muse-glimmer-p150a](https://github.com/iwht-rgen/muse-glimmer-p150a) | Tenstorrent Blackhole P150A · TT-Metalium 自研 · BFP4 全量 / BF16 混合 + DFlash-2 | tg128 21.06 @d0 / 17.69 @512K；预填 4,994 @8K；Spec-Bench 120 题 74.97（3.56×） | ⚠ 自定 BFP4 pack；512K KV；权重 20.09 GiB |
| 83 | [c4pt0r/jade](https://github.com/c4pt0r/jade) | RTX 5090 32GB · jade 自研 C++/CUDA · 官方 NVFP4 + DFlash-2 | reasoning 257 / chat 186 / edits 450；无投机 ~104；TTFT 348 ms @4K | 同引擎 Qwen4 edits 1,209；32K 提示后仍 242 tok/s |
