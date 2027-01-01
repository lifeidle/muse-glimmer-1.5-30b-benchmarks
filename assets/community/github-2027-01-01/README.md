# 社区一手档案 · 2027-01-01（第十七轮，记录 180–190）

按仓库原文逐项照录；⚠ 标注衍生权重/去审查 LoRA/不同口径，聚合吞吐不进入单流图。

| 记录 | 来源 | 硬件 / 引擎 / 量化 | 关键数据 | 备注 |
|---|---|---|---|---|
| #180 | [TandemLLM/TandemEngine](https://github.com/TandemLLM/TandemEngine) | NVIDIA DGX Spark GB10（TandemEngine EXL3 3.25-H5） / TandemEngine v0.26.0 / TandemLLM EXL3 3.25-H5 | 73.0 tok/s C=1（126.7 math） | 一手实测；PPL 6.7228 · KL 0.0444 · Top-1 92.23% |
| #181 | [TandemLLM/TandemEngine](https://github.com/TandemLLM/TandemEngine) | NVIDIA DGX Spark GB10（TandemEngine EXL3 4.00-H6） / TandemEngine v0.26.0 / TandemLLM EXL3 4.00-H6 | 54.6 tok/s C=1（83.7 math） | 一手实测；PPL 6.5944 · KL 0.0212 · Top-1 94.82%（最接近 BF16） |
| #182 | [bertholomus/muse-glimmer-1.5-30b-exlr8-tessera](https://github.com/bertholomus/muse-glimmer-1.5-30b-exlr8-tessera) | NVIDIA DGX Spark GB10（Tessera EXLR8 k3） / Tessera / tesserax 0.8.26 / EXLR8 k3 4.26bpw + FP8 KV | 140.4 tok/s 1 session（8 sessions 260.0 为聚合） | 一手实测；QuantMark fidelity 96.4%（code 97.7%） |
| #183 | [bertholomus/muse-glimmer-1.5-30b-exlr8-tessera](https://github.com/bertholomus/muse-glimmer-1.5-30b-exlr8-tessera) | Apple Mac Studio 256GB（Tessera EXLR8 k4） / Tessera / tesserax 0.8.26 / EXLR8 k4 5.16bpw + BF16 KV | 296.0 tok/s 1 session（8 sessions 430.7 为聚合） | 一手实测；QuantMark fidelity 99.1%（code 99.4%） |
| #184 | [bertholomus/muse-glimmer-1.5-30b-exlr8-tessera](https://github.com/bertholomus/muse-glimmer-1.5-30b-exlr8-tessera) | NVIDIA RTX PRO 6000 Blackwell 96GB（Tessera EXLR8 k4） / Tessera / tesserax 0.8.26 / EXLR8 k4 5.16bpw + FP8 KV | 430.6 tok/s 1 session（8 sessions 749.6 为聚合） | 一手实测；QuantMark fidelity 99.1%；RealMark 3,068.6 (A) |
| #185 | [sakpung-dev/sakpung-muse](https://github.com/sakpung-dev/sakpung-muse) | NVIDIA RTX 5090 32GB（SAKPUNG Mixed NVFP4A16-FP8） / SAKPUNG v0.3.4 / Mixed NVFP4A16-FP8 5.20bpw | 252.6 tok/s T=0（T=0.35 226.5；step 13.87 ms） | 一手实测；0-bit FP4 drift vs HybNV4 reference |
| #186 | [sakpung-dev/sakpung-muse](https://github.com/sakpung-dev/sakpung-muse) | NVIDIA RTX 4090 24GB（SAKPUNG W4A16 + DFlash-2） / SAKPUNG v0.3.4 / Mixed NVFP4A16-FP8 W4A16 | 196.4 tok/s c=1（no-draft 44.6；4.40×） | 一手实测；0-bit FP4 drift vs sm_120a |
| #187 | [mhndayesh/OctaQuanta](https://github.com/mhndayesh/OctaQuanta) | AMD Radeon RX 9070 XT 16GB（OctaQuanta muse15_e8p12） / Strata-odce8 v2 T-037 / OctaQuanta e8p12 7.96 GiB | 54.2 tok/s std（rep 83.6；plain 37.3；llama.cpp tg128 42.4） | 一手实测；WikiText-2 60×512 PPL 8.0740 · KLD 0.271 / Top-1 80.2% |
| #188 | [mhndayesh/OctaQuanta](https://github.com/mhndayesh/OctaQuanta) | AMD Radeon RX 9070 XT 16GB（OctaQuanta muse15_s4k） / Strata-odce8 v2 T-037 / OctaQuanta S4_K e4l4 13.78 GiB | 44.7 tok/s std（rep 73.1；plain 30.8；llama.cpp tg128 37.0） | 一手实测；WikiText-2 PPL 6.7764（优于 Meta 官方 INT4 6.8444）· KLD 0.027 / Top-1 93.6% |
| #189 | [kr4ckhe4d/local-llm-benchmarks](https://github.com/kr4ckhe4d/local-llm-benchmarks) | AMD RX 9070 XT 16GB + Radeon AI PRO R9700 32GB（huihui IQ4R） / Radiance 2.13.0 / huihui abliterated IQ4R-V4 (GPTQ) | 174 tok/s on coding turns（⚠ 去审查衍生） | ⚠ 衍生/非原版权重；IQ4R-V4 calibrated；vision tower in RAM |
| #190 | [MrLordCat/llama.cpp-rdna-lab](https://github.com/MrLordCat/llama.cpp-rdna-lab) | 2× AMD Radeon RX 9070 XT 16GB（llama.cpp-rdna-lab Muse Q6） / llama.cpp-rdna-lab / GGUF Q6 | 44 tok/s behind 400K tokens | 一手实测；— |
