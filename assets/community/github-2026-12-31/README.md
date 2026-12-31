# 社区一手档案 · 2026-12-31（第十六轮，记录 168–179）

按仓库原文逐项照录；⚠ 标注衍生权重/去审查 LoRA/不同口径，聚合吞吐不进入单流图。

| 记录 | 来源 | 硬件 / 引擎 / 量化 | 关键数据 | 备注 |
|---|---|---|---|---|
| #168 | [parth-thakre/rdna4-lab](https://github.com/parth-thakre/rdna4-lab) | AMD Radeon RX 9070 XT 16GB（rdna4-lab Full GPU 模式） / ExLlamaV3 (rdna4-lab) / EXL3 3.0bpw | 95.6 tok/s Low（112.5 Direct，3 编码题中位） | 一手实测；同测 KLD 0.0331 |
| #169 | [parth-thakre/rdna4-lab](https://github.com/parth-thakre/rdna4-lab) | AMD Radeon RX 9070 XT 16GB（rdna4-lab EXL3 3.5bpw） / ExLlamaV3 (rdna4-lab) / EXL3 3.5bpw | 101.0 tok/s Low（128.0 Direct，3 编码题中位） | 一手实测；同测 KLD 0.0187 |
| #170 | [parth-thakre/rdna4-lab](https://github.com/parth-thakre/rdna4-lab) | AMD Radeon RX 9070 XT 16GB（rdna4-lab Radiance Wave 3） / Radiance Wave 3 (rdna4-lab) / Coder393 Radiance Wave 3 | 162.4 tok/s Low（256.5 Direct，Stock 136.9/202.8） | 一手实测；同测 KLD 0.03832 |
| #171 | [seanyourhighness/L0xRE-Runtime](https://github.com/seanyourhighness/L0xRE-Runtime) | NVIDIA RTX 4090 24GB（L0xRE N/150 全 CPU 卸载外实测） / L0xRE Runtime v0.3.3 / L0xRE STQ PAIR1-W18 V3-Low | 236.0 tok/s sustained（+31–42% vs UD/ISTA；N/150 134/150 xhigh） | 一手实测；Club 3090 134/150 xhigh；WT2 KLD 0.0477 / PPL 8.5490 |
| #172 | [thefullctx/bare-engine](https://github.com/thefullctx/bare-engine) | NVIDIA DGX Spark GB10 128GB（BARE v0.10.0） / BARE v0.10.0 / 官方 NVFP4 | 272.0 tok/s peak（copy/edit；91.2 code agentic Rust；71.3 prose） | 一手实测；— |
| #173 | [simplexai-labs/PolyStrata](https://github.com/simplexai-labs/PolyStrata) | Apple M5 Pro 20-core GPU 64GB（PolyStrata Metal） / PolyStrata (Metal) / UD-Q4_K_XL | 175.1 tok/s solo_600（39.7 solo_4k；Apple10 Tree16 54.9 @4k） | 一手实测；0.00 MiB swap |
| #174 | [simplexai-labs/PolyStrata](https://github.com/simplexai-labs/PolyStrata) | NVIDIA DGX Spark GB10 128GB（PolyStrata 0-env） / PolyStrata 0-env / 0-env linux-uma（默认混合） | 62.8 tok/s（0-env linux-uma） | 一手实测；4.15× 读取 / +11.0% 写入 vs AUTOTUNE=0 |
| #175 | [enwove/flyx](https://github.com/enwove/flyx) | NVIDIA RTX 5090 32GB（FLYX 投机解码） / FLYX / UD-IQ2_M + DFlash2 | 405.6 tok/s（UD-IQ2_M + DFlash2；INT4-Q4_K 199.6 chat_short） | 一手实测；无损投机验证 |
| #176 | [sunjeewa/amperegen](https://github.com/sunjeewa/amperegen) | NVIDIA RTX 5090 32GB 575W（amperegen DFlash2 b=16） / amperegen / 官方 NVFP4 + DFlash2 b=16 + 50L Vision | 412 tok/s avg（1,018 peak，6 域平均） | 一手实测；— |
| #177 | [lucky0612/muse-glimmer-1.5-16gb-mac](https://github.com/lucky0612/muse-glimmer-1.5-16gb-mac) | Apple 16GB Mac（IsoPhysics IQ2_M + Squeeze-Q2_K，去审查） / llama.cpp v2.0 IsoPhysics / abliterated IQ2_M + DFlash-2 Squeeze-Q2_K | 18.67 tok/s coding（24.88 peak；25.58–28.79 JSON/tools） | ⚠ 衍生/非原版权重；去审查 KLD 0.0090；WT2 PPL 7.1032 ± 0.1785 |
| #178 | [CanadaApollo6/M3TiS](https://github.com/CanadaApollo6/M3TiS) | NVIDIA RTX 3090 24GiB（M3TiS QAD W4A8） / M3TiS v2 / 官方 INT4 QAD fractional_q4 (W4A8) + DFlash2 | 288.3 tok/s（213.6 纯 Rust 编辑；170+ 长上下文） | 一手实测；1,024/1,024 bit-exact greedy parity |
| #179 | [Systemcr/local-llm-benchmarks](https://github.com/Systemcr/local-llm-benchmarks) | NVIDIA RTX 3090 24GB（glimmer-turbo v0.6.0） / glimmer-turbo v0.6.0 / GGUF Q4_K_M（glimmer-turbo v0.6.0） | 343.9 tok/s ThoroughBench Low peak（341.7 Voxel Castle Low；+75.8%–110.5%） | 一手实测；1M ctx 下 TradingAgents-Lab 3.99 min avg |
