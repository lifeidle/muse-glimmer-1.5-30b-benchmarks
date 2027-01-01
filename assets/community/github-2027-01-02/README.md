# 社区一手档案 · 2027-01-02（第十八轮，记录 191–199）

按仓库原文逐项照录；⚠ 标注衍生权重/去审查 LoRA/不同口径，聚合吞吐不进入单流图。

| 记录 | 来源 | 硬件 / 引擎 / 量化 | 关键数据 | 备注 |
|---|---|---|---|---|
| #191 | [oneES1/glimmer-3090](https://github.com/oneES1/glimmer-3090) | NVIDIA RTX 3090 24GB（Glimmer 3090 FITQ 1.0 T4） / Glimmer 3090 (Ampere) / FITQ 1.0 T4 4.67bpw | 115 tok/s Python generation single stream（256K English prose 45.5；64 streams 970 为聚合） | 一手实测；QuantMark Macro KL 0.008595 / 99.14% fidelity |
| #192 | [gsgun/muse-glimmer-1.5-qad8-bf16ste3-rtx-pro-6000](https://github.com/gsgun/muse-glimmer-1.5-qad8-bf16ste3-rtx-pro-6000) | NVIDIA RTX PRO 6000 Blackwell 96GB（gsgun QAD8 STE4-v2） / Basalt fork (gsgun QAD8) / DERISKED QAD8 BF16STE4-v2 (NVFP4 STE QAT) | 212.2 tok/s C1（C12 med 66.6 / agg 592.4 为聚合） | ⚠ 衍生/非原版权重；S4 gate n=4136 KLD 0.01740 / top-1 92.58%；DERISKED 重打包 |
| #193 | [gsgun/muse-glimmer-1.5-qad8-bf16ste3-rtx-pro-6000](https://github.com/gsgun/muse-glimmer-1.5-qad8-bf16ste3-rtx-pro-6000) | NVIDIA RTX PRO 6000 Blackwell 96GB（gsgun QAD8 STE3 回滚档） / Basalt fork (gsgun QAD8) / DERISKED QAD8 BF16STE3 (NVFP4 STE QAT) | 197.5 tok/s C1（C12 med 53.0 为聚合） | ⚠ 衍生/非原版权重；S4 gate KLD 0.01916 / top-1 92.65%；DERISKED 重打包 |
| #194 | [ampliq-dev/orinfer](https://github.com/ampliq-dev/orinfer) | NVIDIA Jetson AGX Orin 64GB（orinfer UD-Q4_K_XL） / orinfer (sm_87) / UD-Q4_K_XL + DFlash2 (block 16) | 8.23 tok/s plain greedy（DFlash2 17.61 repo-code；高接受提示 70.71） | 一手实测；Greedy spec==plain 64/64；logits KLD 4e-5..5e-4 |
| #195 | [ampliq-dev/orinfer](https://github.com/ampliq-dev/orinfer) | Jetson AGX Orin 64GB + RTX 3080（orinfer split 20 双 GPU） / orinfer 2-worker (Orin + RTX 3080) / UD-Q4_K_XL + DFlash2 | 12.99 tok/s plain greedy（8.43 单 Orin，+54.1%） | 一手实测；5.777 / 8.820 GiB weight arenas |
| #196 | [darkfibr/blackadder](https://github.com/darkfibr/blackadder) | AMD Radeon RX 6800 XT 16GB（BLACKADDER OBLITERATED-Q8） / BLACKADDER v2.8 Vulkan 1.2 / OBLITERATED-Q8 (52/52 L) | 29.56 tok/s（29.68；selective 61.47 2.09×；⚠ 去审查衍生） | ⚠ 衍生/非原版权重；P4 32/32 exact；0 VUID / 0 spills |
| #197 | [darkfibr/blackadder](https://github.com/darkfibr/blackadder) | AMD Radeon RX 6800 XT 16GB（BLACKADDER INT4-Q4_K 1M KV-Vault） / BLACKADDER v2.8 Vulkan 1.2 / 官方 INT4-Q4_K + 1M KV-Vault | 25.57 tok/s（1M KV-Vault needle exact） | 一手实测；1M  needle 精确召回 |
| #198 | [ominousrat/AMPERE](https://github.com/ominousrat/AMPERE) | AMD Radeon RX 9060 XT 16GB（AMPERE UD-Q4_K_XL + DFlash2） / AMPERE / UD-Q4_K_XL + DFlash2 | 15.1 t/s with DFlash2 n_max 4（10.2 t/s 无草稿；2026-12-19） | 一手实测；— |
| #199 | [Cardan64/bumblebee-llm-metingen](https://github.com/Cardan64/bumblebee-llm-metingen) | NVIDIA RTX 3060 12GB（HDLab Lightning FITQ t3 + DFlash2） / HDLab Lightning 0.92.2 / Muse FITQ t3 + DFlash2 drafter | 26 tok/s Dutch（183 code；⚠ 去审查衍生） | ⚠ 衍生/非原版权重；62/63 与 61/63 测试 |
