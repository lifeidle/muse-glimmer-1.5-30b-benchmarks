# 社区一手档案 · 2026-12-22（第七轮，记录 84–88）

| 记录 | 来源 | 硬件 / 引擎 / 量化 | 关键数据 | 备注 |
|---|---|---|---|---|
| 84 | [jakubjasionka/muse-glimmer-1.5-30b-rtx5090-vllm](https://github.com/jakubjasionka/muse-glimmer-1.5-30b-rtx5090-vllm) | RTX 5090 · vLLM 0.35 + SM120 FP8→FP16 注意力 · 官方 NVFP4 + DFlash-2 | c=1 233.9–254.4（Math 389 / Vision 393）；c=8 聚合 897.7；预填 16,216 @10.3K → 6,047 @509K | PPL 2.8216；Top-1 94.79%；417K 冷重载快 75–88× |
| 85 | [Spizzerp/muse-glimmer-1.5-r9700-radiance](https://github.com/Spizzerp/muse-glimmer-1.5-r9700-radiance) | Radeon AI PRO R9700 · radiance 2.11.0 · GGUF Q4（16.1 GiB） | 代码 190 / 文件编辑 390 / 工具环 94 / 散文 93；BetterBench 160；4 流 271 | 200K 会话；63K 深度单步 46 ms；159/159 隐藏测试 |
| 86 | [gionatamettifogo/Muse-Glimmer-1.5-30B-NVFP4-NVIDIA-L40S-vLLM](https://github.com/gionatamettifogo/Muse-Glimmer-1.5-30B-NVFP4-NVIDIA-L40S-vLLM) | NVIDIA L40S 48GB · vLLM 0.35 · 官方 NVFP4 + DFlash（8-bit KV） | 散文 107.05（4 流 350.67）；计数 354.11（4 流 977.34）；4K TTFT 1.39 s / 256K 123.81 s | sparkDash 六类 97.1%；1M 检索 3/3 |
| 87 | [satellitedown/mengine](https://github.com/satellitedown/mengine) | RTX 5090 · mengine v1.1（自研 C++20/CUDA，2D TMA） · ⚠ NVFP4 Abliterated v2 + DFlash-2 + Lookup-Skip | tg256 766–917；coding-turn1 482–651；retrieval 1,179；预填 16,358 @4K | ⚠ 默认去审查 v2（18 rank-1 权重编辑）；JBB-50 拒绝 0/50 |
| 88 | [parth-thakre/exl3-rdna4-recipes](https://github.com/parth-thakre/exl3-rdna4-recipes) | RX 9070 XT 16GB（RDNA4） · ExLlamaV3 + RDNA4/Zen5 补丁 · EXL3 3.0 / 3.5 bpw | 3.0bpw code 128.2（2 流 207.5）；3.5bpw 126.8（2 流 197.9）；预填 1,223–2,133 | 16 GB RAM 可跑；较 stock 解码最高 4.82× |
