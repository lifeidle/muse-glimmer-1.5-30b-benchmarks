# Muse Glimmer 1.5 30B Benchmark Matrix: Quantization x Hardware x Engine

![License: Apache-2.0](https://img.shields.io/badge/License-Apache--2.0-blue?style=flat-square) ![Stars](https://img.shields.io/github/stars/lifeidle/muse-glimmer-1.5-30b-benchmarks?style=flat-square) ![Last commit](https://img.shields.io/github/last-commit/lifeidle/muse-glimmer-1.5-30b-benchmarks?style=flat-square) ![158 data rows](https://img.shields.io/badge/158-data%20rows-blue?style=flat-square) ![57 engines](https://img.shields.io/badge/57-engines-purple?style=flat-square) ![10 charts](https://img.shields.io/badge/10-charts-orange?style=flat-square) ![12 quant families](https://img.shields.io/badge/12-quant%20families-green?style=flat-square)

English · [简体中文](README.zh.md)

## Three images: pick a model -> choose engine & quant -> read the runs

### 1. Pick a model: estimated score after quantization (shared first image)

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/unified/local-quant/unified-quant-dark-en.png">
  <source media="(prefers-color-scheme: light)" srcset="assets/unified/local-quant/unified-quant-light-en.png">
  <img src="assets/unified/local-quant/unified-quant-light-en.png" alt="Estimated score after quantization: GGUF size x full score x fidelity">
</picture>

### 2. Choose the engine & quant tier: match your VRAM

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/decision/hardware-map-en-dark.png">
  <source media="(prefers-color-scheme: light)" srcset="assets/decision/hardware-map-en.png">
  <img src="assets/decision/hardware-map-en.png" alt="Hardware lookup map: VRAM tier x engine family x speed range">
</picture>

### 3. Read the speed: device x quant model x engine

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/decision/speed-by-hardware-en-dark.png">
  <source media="(prefers-color-scheme: light)" srcset="assets/decision/speed-by-hardware-en.png">
  <img src="assets/decision/speed-by-hardware-en.png" alt="All single-stream decode speed: device x quant model x engine (154 runs)">
</picture>

### 4. Five Hugging Face quant packs head-to-head: scores x quality x best local pick

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/unified/quality/hf-five-pack-compare-en-dark.png">
  <source media="(prefers-color-scheme: light)" srcset="assets/unified/quality/hf-five-pack-compare-en.png">
  <img src="assets/unified/quality/hf-five-pack-compare-en.png" alt="Five Muse 1.5 quant packs: official NVFP4, STQ 3.50, STQ 3.00, Coder393 NVFP4 and STQ 3.00 scores and quality">
</picture>

> **Best overall locally: `STQ-3.50bpw-Attn4.00`** (KLD -28.2%, Top-1 +1.17 pp, PPL 1.0386 vs 1.0707 and 2.66 GiB less text than the larger official NVFP4); pick `STQ-3.00bpw-Attn3.50` for 16GB single GPU; for best coding / agent pick Coder393 `STQ-3.00bpw-Attn3.50` (727/798, LCB 95). Sources and protocol: [hf-five-pack-data.json](assets/unified/quality/hf-five-pack-data.json).


### 5. Quantization quality at comparable size: measured fidelity (KLD ↓ / Top-1 ↑)

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/unified/quality/quality-compare-en-dark.png">
  <source media="(prefers-color-scheme: light)" srcset="assets/unified/quality/quality-compare-en.png">
  <img src="assets/unified/quality/quality-compare-en.png" alt="Quantization quality at comparable size: Mean KLD, Top-1 and PPL drift">
</picture>

> Same-protocol groups are directly comparable; ⚠ cross-protocol groups are directional only. Per-row values and sources: [quality/data.json](assets/unified/quality/data.json).



> 158 runs (151 community/author first-hand, 7 official/institutional); each carries three tags L1 hardware/VRAM x L2 quantization x L3 engine; ⚠ = derivative weights / kernel A/B, aggregate never mixed with single-stream; image 1 is a directional estimate, method in [data.json](assets/unified/local-quant/data.json). Interactive: [quant selector](assets/unified/local-quant/interactive.html) · [hardware guide](assets/hardware-guide.html) · [offline matrix](assets/matrix3d.html) · [online 4D matrix](https://models.specul.com/benchmark/matrix4d.html) · per-run data: [BENCHMARKS](assets/BENCHMARKS.md)

**Keywords:** Muse Glimmer 1.5 benchmark, Muse-Glimmer-1.5-30B, Meta 30B local model, DFlash-2, INT4 QAT, NVFP4, GGUF, Unsloth UD v3.1, llama.cpp, vLLM, MLX, muse-inference, RTX 5090, 2x RTX 3090, M5 Pro, 1M context.

> Public "quant x hardware x engine" benchmarks for Muse Glimmer 1.5, using the same method as sister repos `lifeidle/qwen4-35b-a3b-benchmarks` and `lifeidle/mistral-5-nano-nemochonk-95b-benchmarks` — only the subject model differs. Every row is sourced; full per-run data: [BENCHMARKS.md](assets/BENCHMARKS.md).

**Start here: pick a route by tier**

| Tier | Preferred route | Representative decode (single-stream) | Key limit |
| --- | --- | --- | --- |
| **16GB** | RTX 5060/5070 Ti 16GB NVFP4 / V100 16GB VTQ | 54.9 (5060Ti) / 227 structured (5070Ti) / 331 DFlash (V100) | weights 15.7GB+; 1M KV needs offload or INT8 |
| **24GB** | RTX 4090/3090 llama.cpp Q4_K + DFlash2 | 190-222 (4090) / 307 HumanEval (3090) | weights + 1M KV ~22.1 GiB; 1M needs vision offload |
| **32GB** | RTX 5090 NVFP4 full-1M (vLLM) / INT4 (official) | **341-376 reasoning** (NVFP4 1M) / 271.8 @128 (INT4) | NVFP4 Blackwell-only; full 1M needs 32GB |
| **48GB+** | RTX PRO 6000 / 2x3090 / Strix Halo | 171.9 (PRO6000) / 345 (2x3090 code) / 155 (Strix Halo lists) | multi-GPU is TP2/layer-split; aggregate never mixed |
| **Unified (Mac)** | M5 Ultra Helion / M5 Max / M5 Pro llama.cpp | 67.2 @32K (M5 Ultra) / 55.6 (M5 Max) / 18.23 (M5 Pro) | M5 Pro full 1M KV uses 30 GB RSS |
| **New platforms** | Intel Arc B70 / Ascend 950 NPU / Google TPU v6e-1 | 98 DFlash (Arc B70) / 258.8 (NPU) / 64.7 (TPU) | all community first-hand; different engines, direction only |
| **Server reference** | A100 / MI300X (official) | 218.8 / 160.0 tok/s @128 | MI300X is AMD desktop proxy; AA index 34 |

**Full detail (all 158 runs · one table grouped by tier · descending representative speed within tier)**

> Tier order: 16GB → 24GB → 32GB → 48GB+ → Unified → Server → Multi-GPU; ⚠ = derivative weights / kernel A/B; aggregate noted but never counted as single-stream; the #id in the source column maps to the full config (context / prefill / memory) in [BENCHMARKS](assets/BENCHMARKS.md).

| <sub>Tier</sub> | <sub>Hardware</sub> | <sub>Engine</sub> | <sub>Quant</sub> | <sub>Decode tok/s</sub> | <sub>Quality / conditions</sub> | <sub>Source</sub> |
|---|---|---|---|---|---|---|
| <sub>16GB</sub> | <sub>NVIDIA RTX 5080 16GB（​Blackwell sm_​120，​360W…</sub> | <sub>basalt fork（​museglimmer-​stq-​16gb，​v0.11.0+​…</sub> | <sub>STQ-​Trellis 3.50bpw +​ Attn 4.00bpw…</sub> | <sub>427.6 tok/​s 加权解码（​72K 纯 VRAM；​152K 429.6，​262K 421.8，​UGU_​BF16 420.1）</sub> | <sub>BF16 KLD 0.036354 /​ Top-​1 94.26% /​ PPL×1.041483…</sub> | <sub><a href="https://github.com/ouroborosofficial/muse-glimmer-30b-16gb-recipe">#143 ouroborosoffici…</a></sub> |
| <sub>16GB</sub> | <sub>AMD Radeon RX 9070 XT 16GB（​Windows，​HIP gfx1201）</sub> | <sub>tj-​rdna4-​hip（​C+​+​20 原生 HIP +​ DFlash2）</sub> | <sub>ISTA GSQ-​RCO IQ3_​XXS…</sub> | <sub>code/​edit 237–​384（​DFlash-​2，​lossless exact）​；​raw decode 40.9</sub> | <sub>零 PCIe spill；​12.84 GiB VRAM @80K；​verify16 28.8 ms（​30.4 ms @16K）</sub> | <sub><a href="https://github.com/Thejuampi/tj-rdna4-hip">#117 Thejuampi</a></sub> |
| <sub>16GB</sub> | <sub>NVIDIA RTX 5080 16GB（​Blackwell sm_​120a，​Windows 桌面）</sub> | <sub>muse-​strata-​vram16gb-​blackwell…</sub> | <sub>PyRin custom v5（​10.220 GiB…</sub> | <sub>213.5 tok/​s @128K（​峰 299.5；​256K 145.0，​512K 102.0，​1M 46.3；​代码编辑 594.5）</sub> | <sub>128K 与 256K 5/​5 任务全对；​512K 4/​5；​1M NIAH 3/​3；​512K 满杯 12.98 GiB，​主机 spill 0.0 MiB</sub> | <sub><a href="https://github.com/PyRin-c/muse-strata-vram16gb-blackwell">#149 PyRin-​c</a></sub> |
| <sub>16GB</sub> | <sub>AMD Radeon RX 9070 XT 16GB（​Windows 11，​XVI）</sub> | <sub>XVI（​C11 +​ gfx1201 HIP 内核，​Windows 原生）</sub> | <sub>INT4 +​ DFlash（​256K Q8 KV +​ vision）</sub> | <sub>code 145–​154（​DFlash）​/​ prose 77–​87（​DFlash）</sub> | <sub>Ryzen 7 5700G +​ 32 GB RAM；​无 Python/​框架；​默认参数</sub> | <sub><a href="https://github.com/tomatoespotatoes/xvi">#105 tomatoespotatoe…</a></sub> |
| <sub>16GB</sub> | <sub>NVIDIA RTX 5060 Ti 16GB（​PCIe 3.0 x8，​180W）</sub> | <sub>Betelgeuse Glimmer（​MT12 +​ DFlash-​2 +​…</sub> | <sub>GSQ-​RCO IQ3_​XXS（​量化权重）​+​ DFlash-​2</sub> | <sub>code 113 /​ reasoning 82 /​ prose 35</sub> | <sub>Meta DeepSWE v1.1 xhigh 74.1%；​16GB 单卡 +​ 16GB DDR4；​WSL2 +​ Docker</sub> | <sub><a href="https://github.com/L4TN/muse-glimmer-5060ti">#89 L4TN</a></sub> |
| <sub>16GB</sub> | <sub>NVIDIA RTX 5070 Ti 16GB（​sm_​120a，​32GB DDR5，​Linux）</sub> | <sub>muse-​glimmer-​cuda（​C+​+​20/​CUDA 20，​384K KV）</sub> | <sub>EXL3 HQ-​4.00bpw（​12.68GiB）​+​ SoloSpec…</sub> | <sub>106.6 avg（​8-​prompt 面板，​JSON 159.8）​/​ short code 104.1–​108.8…</sub> | <sub>HQ-​4.00bpw 同协议 qbench KLD 0.0152 /​ Top-​1 95.4%（​官方 NVFP4 0.0321）​…</sub> | <sub><a href="https://github.com/BloedeBleidd/muse-glimmer-cuda">#127 BloedeBleidd</a></sub> |
| <sub>16GB</sub> | <sub>NVIDIA Tesla V100-​SXM2 16GB（​sm_​70，​Windows）</sub> | <sub>Strata（​V100 补丁构建）</sub> | <sub>3-​bit GGUF +​ DFlash-​2</sub> | <sub>code 88（​官方 Strata 12）​；​无草稿 36</sub> | <sub>Xeon E5-​2660 v4 +​ 64 GB RAM +​ CUDA 12.9；​V100 专用引擎补丁</sub> | <sub><a href="https://github.com/Abdelhayali/strata-v100">#97 Abdelhayali</a></sub> |
| <sub>16GB</sub> | <sub>AMD Radeon 8060S gfx1151（​ROG Flow Z13，​93W）</sub> | <sub>gufo +​ W4A4 prefill patches（​Windows 11）</sub> | <sub>W4A4 /​ Q4_​K</sub> | <sub>code 77.8 /​ math 72.9（​W4A4）​；​128K multi-​turn 67.5 vs 12.6</sub> | <sub>11/​11 SHA-​256 exact vs  no drafter；​9/​9 tool calls；​math_​nll 0.0998</sub> | <sub><a href="https://github.com/olishoc/Muse-Glimmer-1.5-8060s-Optimisation">#55 olishoc</a></sub> |
| <sub>16GB</sub> | <sub>NVIDIA RTX 2000 Ada 16GB（​sm_​89，​Windows 11）</sub> | <sub>MuseEngine /​ MuseCore…</sub> | <sub>Muse-​Glimmer-​1.5-​30B-​FQ4-​G256…</sub> | <sub>68.3 tok/​s DFlash-​mix（​6.86/​rd；​base M=​1 12.0 @32K…</sub> | <sub>48/​48 精确匹配、​32/​32 快照缓存、​3/​3 NIAH；​单文件 12.2 MiB 无 llama.cpp/​ggml 依赖</sub> | <sub><a href="https://github.com/VJ-2303/MuseEngine">#152 VJ-​2303</a></sub> |
| <sub>16GB</sub> | <sub>RTX 5070 Ti 16GB（​sm_​120，​300W）</sub> | <sub>Basalt +​ Logit-​Lens steering</sub> | <sub>NVFP4 QAT（​official ckpt）</sub> | <sub>63 conv /​ 227 structured（​accept 97.1%）​/​ 45 prose</sub> | <sub>0% 4-​bit requantization drift；​rank-​1 steering audit</sub> | <sub><a href="https://github.com/HemangKumawat/glimmer-lens">#43 HemangKumawat</a></sub> |
| <sub>16GB</sub> | <sub>NVIDIA RTX 5070 Ti 16GB（​纯 Vulkan 1.2，​无 CUDA）</sub> | <sub>OROCHI（​纯 C+​+​17 +​ Vulkan 1.2，​2.3 MB 单二进制）</sub> | <sub>官方 INT4-​Q4_​K（​3.125-​bit DP4A…</sub> | <sub>60.9（​4.7K 真实代码，​无投机解码）</sub> | <sub>52/​52 层 100% GPU，​0 CPU tail，​0 2-​bit 权重，​0 VUID 错误；​8GB RTX 3070 同权重 27.0–​29.1</sub> | <sub><a href="https://github.com/1picassoai/orochi">#118 1picassoai</a></sub> |
| <sub>16GB</sub> | <sub>AMD Radeon RX 6800 16GB（​NoTensorStrata）</sub> | <sub>NoTensorStrata（​无张量核心 Strata 分支）</sub> | <sub>FQ4-​hybrid +​ DFlash2 +​ BF16 MMVF</sub> | <sub>59.2 @1.4K /​ 22.2 @15.2K；​IQ2_​XXS 备选 23.6 @15K（​10.93 GiB）</sub> | <sub>Ryzen 7 5800X3D +​ 64 GB DDR4；​64/​64 stdio parity ·​ 精确贪婪 BF16 MMVF parity</sub> | <sub><a href="https://github.com/fgroo/NoTensorStrata">#123 fgroo</a></sub> |
| <sub>16GB</sub> | <sub>RTX 5060 Ti 16GB（​1×，​50/​52 layers on GPU）</sub> | <sub>TheInfamousJrod tuned…</sub> | <sub>NVFP4 /​ INT4 QAT</sub> | <sub>54.9 R1 /​ 44.3 C1（​50  layers）​；​ full 52  layers 32.3</sub> | <sub>88.5 W；​62.0 tok/​s/​100W</sub> | <sub><a href="https://github.com/TheInfamousJrod/muse-glimmer-1.5-30b-sm86-sm120-tuning">#42 TheInfamousJrod</a></sub> |
| <sub>16GB</sub> | <sub>Tesla V100-​SXM2 16GB（​1×，​sm_​70）</sub> | <sub>VoltaXceed-​Dense v0.1.0（​native CUDA）</sub> | <sub>VTQ_​T4 4.125bpw /​ FITQ-​128 3.73bpw</sub> | <sub>pure AR 34.79–​38.01；​DFlash structured 331.11 /​ code 233.86…</sub> | <sub>100% in VRAM、​0% offload；​≤58°C active cooling best-​of-​3…</sub> | <sub><a href="https://github.com/wjsghk7664/VoltaXceed-Dense">#39 wjsghk7664…</a></sub> |
| <sub>16GB</sub> | <sub>PlayStation 5（​PS5，​AMD Oberon +​ 16GB GDDR6）</sub> | <sub>PS5-​Vulkan-​Inference 自研 gfx1013 运行时…</sub> | <sub>自混 imatrix 量化：​IQ4_​XS(Global)​+​IQ3_​XXS(SWA…</sub> | <sub>日语 28.65/​27.19；​英语 23.61–​31.30；​推理 25.61；​JSON/​代码 47.81–​48.66…</sub> | <sub>⚠ 结构化/​代码投机接受 96.96%（​255/​263）​；​8 系数值验证；​Trunk 100% 驻 GDDR6…</sub> | <sub><a href="https://github.com/akiba-tokyo-jp/PS5-MuseGlimmer-1.5">#76 akiba-​tokyo-​jp</a></sub> |
| <sub>16GB</sub> | <sub>AMD RX 9070 XT 16GB（​RDNA4，​gfx1201，​EXL3 RDNA4 配方）</sub> | <sub>ExLlamaV3 +​ RDNA4 Wave32 /​ Zen5 补丁</sub> | <sub>EXL3 3.0 bpw /​ 3.5 bpw +​ DFlash2 +​ 自适应…</sub> | <sub>3.0bpw code 128.2（​2 流 207.5）​；​3.5bpw code 126.8（​2 流 197.9）</sub> | <sub>视觉与工具调用开启；​16 GB RAM 可跑；​较 stock ExLlamaV3 解码最高 4.82×</sub> | <sub><a href="https://github.com/parth-thakre/exl3-rdna4-recipes">#88 parth-​thakre</a></sub> |
| <sub>16GB</sub> | <sub>NVIDIA RTX 4060 Ti 16GB（​Ubuntu，​llama.cpp PR 35316）</sub> | <sub>llama.cpp PR 35316（​DFlash-​2 vs SoloSpec…</sub> | <sub>ISTA GSQ-​RCO IQ3_​XXS +​ DFlash2 Q4_​K…</sub> | <sub>DFlash-​2 中位 62.34（​响应中位 597 ms）​；​SoloSpec 28.83（​901 ms）​；​顺序计数 180.42</sub> | <sub>28/​31 正确率两模式一致；​SoloSpec 省 1,596 MiB VRAM；​首字 ~410 ms</sub> | <sub><a href="https://github.com/la6su/muse-glimmer-4060ti-bench">#121 la6su</a></sub> |
| <sub>24GB</sub> | <sub>NVIDIA RTX 3090 24GB（​3×3090 主机中的单卡）</sub> | <sub>llama.cpp b13413（​-​-​spec-​draft-​n-​max 16）</sub> | <sub>Unsloth UD-​IQ4_​XS +​ DFlash-​2 drafter…</sub> | <sub>short_​code 576 tok/​s（​low effort）​/​ 667（​off）​；​HumanEval 聚合墙钟 515 /​ 574</sub> | <sub>HumanEval 12/​164（​+​7.3pp vs Qwen4 同 reasoning low）​；​3-​run 平均，​原始 TSV 在仓内</sub> | <sub><a href="https://github.com/sayomiyori/glimmer15-lab">#72 sayomiyori/​glim…</a></sub> |
| <sub>24GB</sub> | <sub>NVIDIA RTX 3090 24GB（​Glimmer-​3090 调优 CUDA 内核）</sub> | <sub>Glimmer-​3090（​llama.cpp fork…</sub> | <sub>Unsloth 官方 GGUF（​未修改）​+​ DFlash2</sub> | <sub>512 tok 111.3 /​ 8K 107.9 /​ 32K 112.4 /​ 128K 124.4…</sub> | <sub>Meta 推荐采样，​temperature=​1；​对 llama.cpp 基线解码 +​14–​26%、​预填 +​41–​69%</sub> | <sub><a href="https://github.com/OrtariaCore/Glimmer-3090">#93 OrtariaCore</a></sub> |
| <sub>24GB</sub> | <sub>RTX 3090 24GB（​300W）</sub> | <sub>llama-​server（​fused MLP kernels…</sub> | <sub>EXL3 4.0 bpw（​Meta INT4 target +​…</sub> | <sub>code 307 tok/​s HumanEval /​ 286 GSM8K；​prose 102–​126（​266 sustained）​…</sub> | <sub>⚠ HumanEval 39/​40、​GSM8K 40/​40；​1M  at 3/​3  needle @500K &​amp; 908K</sub> | <sub><a href="https://github.com/danbunnell/muse-glimmer-1.5-rtx3090">#15 danbunnell</a></sub> |
| <sub>24GB</sub> | <sub>RTX 3090 24GB（​13700K）</sub> | <sub>glimmer-​turbo patched llama.cpp…</sub> | <sub>Meta INT4 QAT +​ q8_​0 KV…</sub> | <sub>long context C+​+​ 41 → 156 → 272 tok/​s（​stock → one tier → turbo）​…</sub> | <sub>⚠ same output（​lossless draft trees）​；​server VRAM 17,882 MiB vs stock 19,150</sub> | <sub><a href="https://github.com/NevermindNilas/glimmer-turbo">#18 NevermindNilas</a></sub> |
| <sub>24GB</sub> | <sub>NVIDIA RTX 3090 24GB（​sm_​86，​262.5W，​Windows 11）</sub> | <sub>glimmer-​forge v0.2.5（​Rust +​ sm_​86 CUDA…</sub> | <sub>Unsloth UD-​Q4_​K_​XL（​GGUF 原生存放）</sub> | <sub>spec-​bench ZE 261.2–​305.3 /​ Code Edit 938.6–​1,108.8（​EXACT_​MATCH）​…</sub> | <sub>同机 QEngine v2.7 Narrative 151.7 /​ code 214.3–​227.0…</sub> | <sub><a href="https://github.com/ApatheticMioz/glimmer-forge">#134 ApatheticMioz</a></sub> |
| <sub>24GB</sub> | <sub>NVIDIA RTX 4090 24GB（​i7-​14700K，​32 GB DDR5…</sub> | <sub>Basalt-​Ada（​CUDA-​graphed DFlash-​2…</sub> | <sub>Muse-​Glimmer-​1.5-​30B-​Unbound Basalt…</sub> | <sub>240.7 tok/​s DSpine LoRA v2 k=​8（​MTP3 184.7/​172.5，​无草稿 93.1；​457K 123.7）</sub> | <sub>⚠ ⚠ Unbound 去审查衍生权重；​gumbel-​sampling 1 agent 187→256 tok/​s（​接受率 44%→69%）​…</sub> | <sub><a href="https://github.com/blockgameentity/the-glimmer-team">#156 blockgameentity</a></sub> |
| <sub>24GB</sub> | <sub>NVIDIA TITAN RTX 24GB（​Turing sm_​75，​8K 上下文）</sub> | <sub>glimmer-​turbo-​sm75（​llama.cpp 非官方 sm_​75 移植）</sub> | <sub>官方 INT4 +​ DFlash2</sub> | <sub>单请求中位 230.2（​Ollama llama-​server 基线 103.6，​2.22×）</sub> | <sub>8,192 token 单请求；​预热后约 16.7 GiB 显存；​RTX 2080 Ti 11 GiB 放不下</sub> | <sub><a href="https://github.com/munggae-dev/glimmer-turbo-sm75">#98 munggae-​dev</a></sub> |
| <sub>24GB</sub> | <sub>NVIDIA RTX 3090 24GB（​agentic playbook）</sub> | <sub>Strata（​alesha-​pro/​Strata bf172658）</sub> | <sub>packed INT4 +​ DFlash-​2 +​ 256K KV</sub> | <sub>227–​320（​&​lt;64K）​；​同机 llama.cpp Q4_​K DF2 126 live /​ 177 @130K</sub> | <sub>3/​3 长程编码任务通过、​0 脚本 bug；​136K 上下文占 36%；​同仓另测 M5 Max Sushi</sub> | <sub><a href="https://github.com/egemen-candir/muse-glimmer-agentic-playbook">#115 egemen-​candir</a></sub> |
| <sub>24GB</sub> | <sub>NVIDIA RTX 3090 24GB（​GA102，​350W，​裸机模块）</sub> | <sub>chaOS-​sn-​mc（​Rust 裸机 Ampere 模块 +​ QEMU 引导）</sub> | <sub>官方 NVFP4（​CHGL4NV4 v1）​+​ DFlash-​2…</sub> | <sub>222.8 GPU /​ 267.0 wall（​v0.5.7 B=​16）​；​235.6 GPU +​ 8.00/​16 draft 接受</sub> | <sub>SHA-​256 一致性；​4 活跃 batch slot +​ 3 prefix slot；​VRAM 23,362/​24,576 MiB</sub> | <sub><a href="https://github.com/sub-net/chaOS-sn-mc-ampere">#81 sub-​net</a></sub> |
| <sub>24GB</sub> | <sub>RTX 4090 24GB（​400W，​~2.4GB desktop footprint）</sub> | <sub>llama.cpp CUDA sm_​89（​fused Q4_​1 MMA…</sub> | <sub>Meta QAD INT4 Q4_​K GGUF…</sub> | <sub>single-​stream code 190–​222 tok/​s；​100K follow-​up 146.6…</sub> | <sub>DFlash2 enabled；​long-​context needle retrieval verified…</sub> | <sub><a href="https://github.com/lucataco/Muse-Glimmer-1.5-RTX-4090">#14 lucataco</a></sub> |
| <sub>24GB</sub> | <sub>AMD Radeon RX 7900 XTX 24GB（​Linux，​Enigma LABZ）</sub> | <sub>Citri（​Enigma LABZ 调优配置）</sub> | <sub>Unsloth UD-​Q4_​K_​XL +​ DFlash2</sub> | <sub>code 202 /​ prose 98</sub> | <sub>无超频无功耗调校；​峰值 23.3 GiB</sub> | <sub><a href="https://github.com/jarojarojaro-jaro/enigma-labz">#103 jarojarojaro-​ja…</a></sub> |
| <sub>24GB</sub> | <sub>Windows 11（​glimmer-​turbo-​win，​RTX 3090）</sub> | <sub>ApatheticMioz glimmer-​turbo Windows…</sub> | <sub>Q4_​K +​ DFlash-​2</sub> | <sub>code 198–​199（​low）​/​ 140–​150（​high）​；​math 190–​214；​prose 122–​139</sub> | <sub>cold needle 512,997-​token prompt still 73.2 tok/​s…</sub> | <sub><a href="https://github.com/ApatheticMioz/glimmer-turbo-win">#57 ApatheticMioz</a></sub> |
| <sub>24GB</sub> | <sub>RTX 5090 Laptop 24GB（​GB20? mobile GPU，​240W）</sub> | <sub>vLLM v2（​PR #75696 +​ index/​ block DFlash-​2…</sub> | <sub>Meta NVFP4 QAT +​ DFlash-​2…</sub> | <sub>reasoning 189.7（​peak 194.3）​tok/​s；​code 173.5；​greedy 198.5…</sub> | <sub>502K  needle PASS；​ no DFlash2 baseline only 41.3 tok/​s…</sub> | <sub><a href="https://github.com/batschu/Muse-Glimmer-1.5-30B-RTX5090M-vLLM">#16 batschu</a></sub> |
| <sub>24GB</sub> | <sub>AMD Radeon RX 7900 XTX 24GB…</sub> | <sub>citri（​Windows 原生移植）</sub> | <sub>Meta INT4 +​ Meta DFlash2</sub> | <sub>写 180 @2K /​ 163 @24K /​ 166 @59K /​ 131 @112K /​ 105 @324K；​读 1,659 @2K</sub> | <sub>19.2 GB 下载；​temp 1 /​ top-​p 0.95 /​ top-​k 64；​400W 满负载</sub> | <sub><a href="https://github.com/mldixdev/citri-museglimmer15-rx7900xtx-windows">#138 mldixdev</a></sub> |
| <sub>24GB</sub> | <sub>NVIDIA RTX 3090 24GB（​SM86，​Rust +​ 手写 SM86 CUDA）</sub> | <sub>baku2（​Rust +​ SM86 CUDA +​ AVX-​512 VNNI…</sub> | <sub>Q4_​K_​L GGUF（​最高 720K 上下文）</sub> | <sub>177.0 tok/​s Rust-​512 贪婪（​157.4；​EN-​256 79.3，​4K-​JA 83.3）</sub> | <sub>Rust-​512 sampled 163.2；​EN-​256 sampled 78.6；​单用户 DFlash-​2 +​ CUDA Graph 125–​177</sub> | <sub><a href="https://github.com/nukanoto/baku2">#148 nukanoto</a></sub> |
| <sub>24GB</sub> | <sub>NVIDIA RTX 3090 24GB（​QEngine 2.7）</sub> | <sub>QEngine 2.7（​MIT，​Rust/​CUDA）</sub> | <sub>GGUF 17.8 GB（​Unsloth UD-​Q4_​K_​XL 类）</sub> | <sub>文本 160 /​ 代码 288；​2 卡 243 /​ 411；​3 卡 339 /​ 590</sub> | <sub>2026-​12-​24 实测；​同仓支持 Mistral 5 Nano 与 Qwen4 多卡</sub> | <sub><a href="https://github.com/bpx03/QEngine">#124 bpx03</a></sub> |
| <sub>24GB</sub> | <sub>1–​2× RTX 3090 24GB（​llama.cpp Q4_​K）</sub> | <sub>lulakien 1M KV probe +​ DFlash-​2</sub> | <sub>Q4_​K</sub> | <sub>code 144–​269（​greedy）​；​1M depth decode 196（​accept 5.1）</sub> | <sub>needle 3/​3；​4 agent short stream 477–​540 aggregate（​not single-​stream）</sub> | <sub><a href="https://github.com/lulakien/muse-glimmer-1.5-30b-rtx3090">#63 lulakien</a></sub> |
| <sub>24GB</sub> | <sub>NVIDIA RTX 3090 24GB（​280W，​Ryzen 7 5800X3D…</sub> | <sub>glimmer-​turbo-​win +​ llama.cpp（​DFlash-​2）</sub> | <sub>Muse Glimmer 1.5 Uncensored Q5_​K_​M +​…</sub> | <sub>写代码 138 /​ reasoning 166（​turbo-​win）​；​llama.cpp +​ Q5 95；​无草稿 29</sub> | <sub>⚠ 52/​52 checks 首轮通过；​⚠ 权重为 Uncensored 衍生（​AtomicChat GGUF）</sub> | <sub><a href="https://github.com/Cassiiopeia/muse-glimmer-1.5-3090-benchmark">#133 Cassiiopeia</a></sub> |
| <sub>24GB</sub> | <sub>RTX 3090 24GB（​300W）</sub> | <sub>vLLM 128K Auto launcher</sub> | <sub>Meta INT4 weights +​ vLLM +​ DFlash-​2</sub> | <sub>long-​log scenario generation ~131.5 tok/​s…</sub> | <sub>incl benchmark client and 2026-​12-​19 measured</sub> | <sub><a href="https://github.com/Cesar7220/Muse-Glimmer-1.5-30B-RTX3090">#20 Cesar7220</a></sub> |
| <sub>24GB</sub> | <sub>RTX 3090 24GB（​262.5W power-​limited）</sub> | <sub>bgeneto optimized engine</sub> | <sub>Q4_​K</sub> | <sub>code ~113 single-​stream /​ ~176 aggregate@3  stream…</sub> | <sub>±10% run-​to-​run（​T=​1.0）​；​3×256K context aggregation 763（​not single-​stream）</sub> | <sub><a href="https://github.com/bgeneto/muse-glimmer-3090">#64 bgeneto</a></sub> |
| <sub>24GB</sub> | <sub>Olares One ·​ RTX 5090 Laptop 24GB +​ 91GB RAM</sub> | <sub>Strata muse（​Olares One 配方）</sub> | <sub>ISTA-​DASLab GSQ-​RCO IQ3_​XXS…</sub> | <sub>short 113–​117 /​ 800-​token code 155 /​ 1000-​token essay 62；​105K 上下文 72.3</sub> | <sub>temperature 0，​effort none；​权重 12.63 GB +​ 草稿 1.65 GB +​ mmproj 2.06 GB</sub> | <sub><a href="https://github.com/Yushell/Muse-Glimmer-1.5-30B-GSQ-RCO-IQ3_XXS-Strata-Olares-One">#110 Yushell</a></sub> |
| <sub>24GB</sub> | <sub>NVIDIA RTX 5090 Laptop 24GB（​QALT v1.8.0）</sub> | <sub>QALT v1.8.0（​自研 CUDA）</sub> | <sub>官方 NVFP4 +​ DFlash-​2</sub> | <sub>100 请求 pooled decode 169.09（​自然停止 100/​100）​；​4K 预填 4,057 /​ decode 183.2…</sub> | <sub>exact checks 19/​19；​同仓 2×3090 12 请求均 195.4（​pooled 193.0）</sub> | <sub><a href="https://github.com/kea9997/QALT">#90 kea9997</a></sub> |
| <sub>24GB</sub> | <sub>AMD RX 7900 XT 20GB（​gfx1100，​ROCm，​256K）</sub> | <sub>llama.cpp +​ 11 个 RDNA3/​ROCm 补丁…</sub> | <sub>Unsloth UD-​Q3_​K_​XL +​ DFlash2 Q4_​K_​M…</sub> | <sub>code_​g 99.60（​+​27.8%）​/​ en_​g 51.22（​+​35.5%）​/​ tech_​g 73.50…</sub> | <sub>greedy 与 T=​1.0 两组；​code_​g 接受率 68.7%；​220K 安全水位峰值 18,602 MiB</sub> | <sub><a href="https://github.com/Theblackcat98/muse-glimmer-7900xt">#78 Theblackcat98</a></sub> |
| <sub>24GB</sub> | <sub>RTX 5090 Laptop /​ RTX 4000（​inordic config）</sub> | <sub>inordic optimized（​speed.py）</sub> | <sub>4-​bit</sub> | <sub>76 chat /​ 204 agent /​ 512 copy /​ 4,632  read 36K（​live）</sub> | <sub>three-​machine comparison；​ read prompt  up to 4,442–​4,482（​optimized）</sub> | <sub><a href="https://github.com/inordic/Muse-glimmer-1-5-RTX5090M-RTX4000">#47 inordic</a></sub> |
| <sub>24GB</sub> | <sub>NVIDIA RTX A5000 24GB（​Ampere，​Rust +​ CUDA…</sub> | <sub>muse-​rs（​Rust +​ CUDA，​移植 DFlash-​2 图）</sub> | <sub>INT4 GGUF（​DFlash-​2 草稿）</sub> | <sub>40 tok/​s 带草稿 @321K（​无草稿约 34；​真实对话首轮 222→286）</sub> | <sub>无草稿单流约 34 tok/​s；​8 token 随行仅多 3 ms；​部分区间草稿反慢（​132/​148 vs 171/​168）</sub> | <sub><a href="https://github.com/atlasoft/muse-rs">#153 atlasoft</a></sub> |
| <sub>24GB</sub> | <sub>NVIDIA L4 22.5GB（​300 GB/​s，​INT4）</sub> | <sub>自研 L4 推理栈（​DFlash-​2 块扩散）</sub> | <sub>INT4（​14.2GB /​ 磁盘 14.7GB）​+​ DFlash-​2…</sub> | <sub>无草稿 15.8 /​ DFlash-​2 40.5（​2.57×，​17.1 GB）</sub> | <sub>MMMU Pro 15 题 11/​15（​78.6% completed）​；​3.96 接收/​步；​temp 0 确定性一致</sub> | <sub><a href="https://github.com/vblearnstowritecode/muse-glimmer-gpu">#139 vblearnstowrite…</a></sub> |
| <sub>24GB</sub> | <sub>RTX 4090 24GB +​ 128GB DDR5…</sub> | <sub>llama.cpp local audit…</sub> | <sub>Unsloth UD-​Q4_​K_​XL（​15.69 GB…</sub> | <sub>UD-​Q4_​K_​XL 53.42/​53.44/​53.35（​mean 53.40）​tok/​s…</sub> | <sub>needle tests all passed；​Q4  vs Q5  fast 30%…</sub> | <sub><a href="https://github.com/adeism/muse-glimmer-1.5-30b-rtx4090-audit">#19 adeism</a></sub> |
| <sub>24GB</sub> | <sub>RTX 3090 24GB（​vLLM Ampere，​INT4 variant）</sub> | <sub>vLLM +​ Marlin/​Humming…</sub> | <sub>INT4-​vLLM /​ INT4-​Hybrid /​ W4</sub> | <sub>INT4-​vLLM prose 95 /​ code 333；​Meta INT4 plugin prose 79 /​ code 324…</sub> | <sub>Top-​1 90.21% /​ 92.67%（​W4）​vs BF16；​GSM8K 0.9727…</sub> | <sub><a href="https://github.com/guilhermedemelocabral/muse-glimmer-1.5-int4-vllm-ampere">#54 guilhermedemelo…</a></sub> |
| <sub>24GB</sub> | <sub>NVIDIA RTX 3090 24GB（​YURI-​1M，​Strata v0.2.38）</sub> | <sub>Strata v0.2.38（​YURI-​1M sm_​86 补丁 +​ KVQSA…</sub> | <sub>YURI IQ2_​XS /​ IQ3_​XXS +​ dflash-​Q4_​K +​…</sub> | <sub>IQ2_​XS 1M：​334.3 code-​edit 突发 /​ 136.3 greedy /​ 82.9 Lossless DFlash-​2…</sub> | <sub>1M 落在 16GB 消费卡；​50/​50 Refusal-​50；​math/​code/​logic 全过；​含 YURI v2 steering</sub> | <sub><a href="https://github.com/nexuslinkproductions/Muse-Glimmer-1.5-30B-YURI-1M">#92 nexuslinkproduc…</a></sub> |
| <sub>24GB</sub> | <sub>AMD RX 7900 XTX 24GB（​Citri Vulkan）</sub> | <sub>Citri（​RX 7900 XTX /​ XT Vulkan 引擎）</sub> | <sub>INT4（​15.69 GB）​+​ Meta DFlash2 drafter +​…</sub> | <sub>Python DFlash2 143.24（​无草稿 42.92）​；​English DFlash2 103.71（​无草稿 42.90）</sub> | <sub>Strata 冻结提示词对照；​单卡 7900 XTX/​XT；​视觉投影开启</sub> | <sub><a href="https://github.com/kazuho/citri-museglimmer15-rx7900xtx">#95 kazuho</a></sub> |
| <sub>24GB</sub> | <sub>NVIDIA RTX 4090 24GB（​Windows C+​+​20/​CUDA）</sub> | <sub>glimmer（​C+​+​20/​CUDA，​Ada Tensor-​Core 核）</sub> | <sub>INT4-​Q4_​K（​15.7 GB，​张量切分重排）​+​ DFlash-​2</sub> | <sub>T=​1 原始 56.76（​约 93.5% GDDR6X roofline）​…</sub> | <sub>视觉塔自动放 GPU 1（​RTX 3060 3.58 GiB）​，​不占 4090 KV 显存；​0 寄存器溢出</sub> | <sub><a href="https://github.com/webhead2oo9/glimmer">#113 webhead2oo9</a></sub> |
| <sub>32GB</sub> | <sub>NVIDIA RTX 5090 32GB（​SM120，​CUDA 13.5，​Linux）</sub> | <sub>Outshine（​Blood 0.0.23 +​ CUDA…</sub> | <sub>官方 Muse-​Glimmer-​1.5-​30B-​NVFP4…</sub> | <sub>580 tok/​s 编码轮贪婪（​20 次代码编辑 586；​同机 Loopy 352 /​ Infernix 409…</sub> | <sub>与官方权重逐字节一致，​仅草稿量化；​160 轮 Claude Code 会话实测</sub> | <sub><a href="https://github.com/sddamico/outshine-engine">#151 sddamico</a></sub> |
| <sub>32GB</sub> | <sub>RTX 5090 32GB（​CUDA/​CUTLASS native）</sub> | <sub>filliptm muse-​glimmer-​cuda…</sub> | <sub>NVFP4</sub> | <sub>428.2 coding /​ 423.1 JSON（​DFlash-​2 lossless）</sub> | <sub>16/​16 quality gate；​768/​768 bit-​exact；​aggregate counted separately</sub> | <sub><a href="https://github.com/filliptm/muse-glimmer-cuda">#50 filliptm</a></sub> |
| <sub>32GB</sub> | <sub>NVIDIA RTX 5090 32GB（​phylotic .jane）</sub> | <sub>phylotic（​零重打包 .jane 格式，​CUDA sm_​120a）</sub> | <sub>官方 NVFP4-​g16（​Stock，​未去审查）</sub> | <sub>355.4 /​ 357.9（​154 题套件）​；​475 @64K；​221–​262 @1M</sub> | <sub>NVFP4 KV 与 FP32 cos=​0.999999；​154 题 128/​154（​83.1%）​；​66/​66 CTest、​0 spill</sub> | <sub><a href="https://github.com/saddestmartian/phylotic">#116 saddestmartian</a></sub> |
| <sub>32GB</sub> | <sub>NVIDIA RTX 5090 32GB（​jade 引擎）</sub> | <sub>jade（​自研 C+​+​/​CUDA，​RTX 5090）</sub> | <sub>官方 NVFP4 +​ 官方 DFlash-​2（​INT4 GGUF 草稿）</sub> | <sub>reasoning 257 /​ chat 186 /​ edits 450（​无投机约 104）</sub> | <sub>32K 提示后生成维持 242 tok/​s；​1M 上下文 490–​614（​Qwen4 同引擎）</sub> | <sub><a href="https://github.com/c4pt0r/jade">#83 c4pt0r</a></sub> |
| <sub>32GB</sub> | <sub>NVIDIA RTX 5090 32GB（​sm_​120a，​mengine）</sub> | <sub>mengine v1.1（​自研 C+​+​20/​CUDA，​2D TMA W4A4）</sub> | <sub>⚠ NVFP4 +​ Abliterated v2…</sub> | <sub>tg256 766–​917（​no-​spec 97）​；​coding-​turn1 482–​651；​retrieval 1,179</sub> | <sub>⚠ JBB-​50 拒绝 0/​50；​KL 0.01272（​ans）​；​⚠ 默认去审查 v2 权重</sub> | <sub><a href="https://github.com/satellitedown/mengine">#87 satellitedown</a></sub> |
| <sub>32GB</sub> | <sub>RTX 5090（​sm_​120a）</sub> | <sub>self-​written CUDA kernels +​ Rust serving…</sub> | <sub>Meta NVFP4 QAT +​ DFlash-​2（​DSpark）</sub> | <sub>single-​stream 240.9 tok/​s；​B=​8 227.4/​ stream（​1,819 aggregate）​…</sub> | <sub>⚠ B=​80/​K=​6/​T=​256 accept 83.5%；​structured completion single-​stream &​gt;400 tok/​s</sub> | <sub><a href="https://github.com/surya501/muse-glimmer-5090">#28 surya501</a></sub> |
| <sub>32GB</sub> | <sub>RTX 5090 32GB</sub> | <sub>vLLM（​upstream nightly）</sub> | <sub>Meta NVFP4 QAT +​ DFlash-​2</sub> | <sub>single request 204 tok/​s（​6 median of runs 155–​350）​…</sub> | <sub>draft acceptance varies by prompt；​same machine Qwen4-​35B-​A3B comparison 262…</sub> | <sub><a href="https://github.com/leo-dcfa/muse-glimmer-1.5-vllm-rtx5090">#30 leo-​dcfa</a></sub> |
| <sub>32GB</sub> | <sub>AMD Radeon AI PRO R9700 32GB…</sub> | <sub>radiance 2.11.0（​RDNA4 调优构建）</sub> | <sub>GGUF Q4（​权重 16.1 GiB +​ 5.3 GiB cache…</sub> | <sub>代码 190 /​ 文件编辑 390 /​ 工具环 94 /​ 散文 93；​BetterBench 160；​4 流聚合 271</sub> | <sub>91 题端到端 346 s（​stock 402）​；​63K 深度单步 46 ms；​5 级棋类 159/​159 隐藏测试</sub> | <sub><a href="https://github.com/Spizzerp/muse-glimmer-1.5-r9700-radiance">#85 Spizzerp</a></sub> |
| <sub>32GB</sub> | <sub>Whizzfer engine（​NVFP4 +​ DFlash-​2）</sub> | <sub>Whizzfer（​official NVFP4 +​ DFlash-​2）</sub> | <sub>NVFP4 QAT</sub> | <sub>183 single-​stream；​tool calls 183.1 /​ 123K warm 127.6 /​ 123K cold 116.6</sub> | <sub>1.25–​1.90× vs baseline；​3/​3 needle @123K；​99.98% prefix hit warm</sub> | <sub><a href="https://github.com/WhizzleWhizzle/whizzfer">#65 WhizzleWhizzle</a></sub> |
| <sub>32GB</sub> | <sub>RTX 5090 32GB（​INT4，​official）</sub> | <sub>Meta muse-​inference（​blog official table）</sub> | <sub>INT4 QAT（​INT4w/​INT8a）</sub> | <sub>271.8 /​ 257.5 /​ 246.7 /​ 251.6 /​ 230.3 /​ 182.7</sub> | <sub>128K still at input 182.7 tok/​s；​official single-​request peak</sub> | <sub><a href="https://research.meta.ai/blog/muse-glimmer-1-5">#2 Meta official…</a></sub> |
| <sub>32GB</sub> | <sub>NVIDIA RTX 5090 32GB（​BFuzed4.46，​单请求）</sub> | <sub>BFuzed（​自研位平面重建引擎）</sub> | <sub>BFuzed4.46（​16.6GB 文件，​4.46 bpw）</sub> | <sub>conversation 181 /​ code 376 /​ highest 2,049（​单请求，​temp 0.6）</sub> | <sub>KLD 0.012166 /​ Top-​1 96.97%（​FP32 exact 参考）​，​优于同体积 UD-​Q4_​K_​XL（​0.028208…</sub> | <sub><a href="https://github.com/BFuzed/BFuzed">#132 BFuzed</a></sub> |
| <sub>32GB</sub> | <sub>RTX 5090 32GB（​Unsloth Desktop）</sub> | <sub>Unsloth Desktop /​ llama.cpp</sub> | <sub>UD-​Q4_​K_​XL（​15.69 GB，​ from Meta INT4 QAT…</sub> | <sub>170 tok/​s（​Unsloth official）</sub> | <sub>vs QAT reference：​mean KLD 0.01330（​Meta built-​in GGUF 0.01348）​；​top-​1 99.31%</sub> | <sub><a href="https://unsloth.ai/docs/models/muse-glimmer">#12 Unsloth officia…</a></sub> |
| <sub>32GB</sub> | <sub>RTX 5090 32GB（​NVFP4，​official）</sub> | <sub>Meta muse-​inference（​blog official table）</sub> | <sub>NVFP4 QAT（​Blackwell native）</sub> | <sub>258.6 /​ 258.5 /​ 254.5 /​ 245.6 /​ 226.7 /​ 162.1</sub> | <sub>DFlash2 speculative decoding；​batch=​1；​16 token/​step</sub> | <sub><a href="https://research.meta.ai/blog/muse-glimmer-1-5">#1 Meta official…</a></sub> |
| <sub>32GB</sub> | <sub>RTX 5090 32GB（​NVFP4，​1M ctx）</sub> | <sub>vLLM +​ Triton fusion（​patch_​muse_​fusions.py…</sub> | <sub>NVFP4 QAT（​W4A4）</sub> | <sub>161 prose /​ 341–​376 reasoning（​peak 433）​/​ 256–​296 code @T1.0</sub> | <sub>C4 aggregate 818–​878（​246/​ stream）​；​1M full context；​DFlash 15</sub> | <sub><a href="https://github.com/mxfp0/Muse-Glimmer-1.5-30B-NVFP4-RTX-5090">#37 mxfp0</a></sub> |
| <sub>32GB</sub> | <sub>AMD Radeon AI PRO R9700 32GB（​HIP Recipe，​210/​300W）</sub> | <sub>llama.cpp 修补版 HIP（​210W/​300W 对照 Vulkan）</sub> | <sub>官方 GGUF Q4 +​ DFlash-​2 +​ Vision…</sub> | <sub>code 中位 130.09 /​ 峰 178.11（​300W，​Vulkan 67.84）​…</sub> | <sub>step 81.5→44.02 ms（​1.85×）​；​短 TTFT 366.2→198.3 ms；​峰值 23.78 GiB @256K</sub> | <sub><a href="https://github.com/ruuts/muse-glimmer-1.5-r9700">#94 ruuts</a></sub> |
| <sub>32GB</sub> | <sub>Tenstorrent Blackhole P150A 32GB GDDR6</sub> | <sub>TT-​Metalium 自研内核（​8 银行 GDDR6，​512K）</sub> | <sub>BFP4 全量（​bfp4_​all）​/​ BF16 混合…</sub> | <sub>tg128 21.06 @d0（​BFP4）​/​ 20.44 @64K /​ 17.69 @512K…</sub> | <sub>⚠ Spec-​Bench 120 题 overall 74.97（​BFP4）​/​ 70.13（​mixed）​；​mean accept 5.22</sub> | <sub><a href="https://github.com/iwht-rgen/muse-glimmer-p150a">#82 iwht-​rgen</a></sub> |
| <sub>32GB</sub> | <sub>NVIDIA RTX 5090 32GB（​BFuzed8.19，​单请求）</sub> | <sub>BFuzed（​自研位平面重建引擎）</sub> | <sub>BFuzed8.19（​30.5GB 文件，​8.19 bpw）</sub> | <sub>conversation 115 /​ code 195 /​ highest 1,849（​单请求，​temp 0.6）</sub> | <sub>KLD 0.000101 /​ Top-​1 99.70%（​FP32 exact 参考）​；​与 Q8_​K_​XL（​0.000109）​同距，​体积仅其一半</sub> | <sub><a href="https://github.com/BFuzed/BFuzed">#131 BFuzed</a></sub> |
| <sub>32GB</sub> | <sub>NVIDIA RTX 5090 32GB（​BFuzed16，​单请求）</sub> | <sub>BFuzed（​自研位平面重建引擎）</sub> | <sub>BFuzed16（​lossless BF16，​40.6GB 文件）</sub> | <sub>conversation 65 /​ code 128 /​ highest 230（​单请求，​temp 0.6）</sub> | <sub>KLD 0.000007 /​ Top-​1 99.95%（​FP32 exact 参考，​混合文本）​；​lossless 保存 BF16 原始权重</sub> | <sub><a href="https://github.com/BFuzed/BFuzed">#130 BFuzed</a></sub> |
| <sub>32GB</sub> | <sub>Intel Arc Pro B70 32GB（​B-​Line，​1M 上下文）</sub> | <sub>B-​Line（​B70 长上下文调优）</sub> | <sub>官方 INT4 4-​bit</sub> | <sub>36–​67K 177 /​ 103–​126K 162 /​ 228K 144 /​ 505K 114</sub> | <sub>带图像输入；​10/​10 或 8/​10 长上下文通过率</sub> | <sub><a href="https://github.com/otaliptus/glimmer-1.5-b70">#108 otaliptus</a></sub> |
| <sub>32GB</sub> | <sub>RTX 5090（​NVFP4，​GEMV optimized）</sub> | <sub>bloomery attention GEMV  kernel</sub> | <sub>NVFP4</sub> | <sub>31.9 → 82.2（​+​157.7%）​；​depth 4096 31.78 → 81.2</sub> | <sub>⚠ PR first-​hand A/​B；​confidence interval ±0.24</sub> | <sub><a href="https://github.com/midagedev/bloomery/pull/1390">#38 midagedev/​bloom…</a></sub> |
| <sub>32GB</sub> | <sub>AMD Instinct MI50 32GB（​gfx906，​HIP Wave64）</sub> | <sub>自研 HIP grouped 核（​可选 DFlash-​2 W4A16）</sub> | <sub>Meta 官方 QAT INT4 W4A8（​grouped 核）</sub> | <sub>29.3（​target 单流）​；​DFlash-​2 block=​16 56.53（​Python 代码，​2.08×）​；​1M 位置 2.42</sub> | <sub>KV prefix 复用 TTFT 21.3 s → 227.4 ms；​~14.1 GiB @8K；​1M 3/​3 针召回（​首/​中/​尾）</sub> | <sub><a href="https://github.com/remiehneppo/muse-glimmer-1.5-gfx906">#140 remiehneppo</a></sub> |
| <sub>32GB</sub> | <sub>Intel Arc Pro B65 32GB（​20 Xe  kernel）</sub> | <sub>xe-​serve 0.17.0-​rc.1</sub> | <sub>INT4 QAT（​fractional_​q4，​INT4 KV）</sub> | <sub>29.19 serial /​ 67.09 DFlash-​2 K15（​accept 12-​20%）</sub> | <sub>not an officially validated card；​C1；​reasoning xhigh…</sub> | <sub><a href="https://github.com/SergiioB/xe-serve/issues/209">#33 SergiioB xe-​ser…</a></sub> |
| <sub>32GB</sub> | <sub>Tenstorrent Blackhole P150a 32GB…</sub> | <sub>tt-​muse（​Rust bare-​metal RV32IM 内核…</sub> | <sub>官方 NVFP4（​417 个设备常驻矩阵 14.91 GB）</sub> | <sub>28.1 tok/​s Plain B=​1 无草稿（​DFlash2 B=​8 52.2–​58.1 /​ B=​16 51.4–​64.4）</sub> | <sub>DFlash2 贪婪一致性 511/​512（​EN/​JA/​Code/​Math）​…</sub> | <sub><a href="https://github.com/yayoimizuha/tt-muse">#145 yayoimizuha</a></sub> |
| <sub>32GB</sub> | <sub>Apple M2 Pro 32GB（​~200 GB/​s 统一内存，​MLX 原生 NVFP4）</sub> | <sub>MLX 原生零拷贝 NVFP4 引擎 +​ Metal 融合内核（​P2 实验）</sub> | <sub>Meta NVFP4 官方权重（​MLX 零拷贝）​+​ DFlash-​2…</sub> | <sub>基线 10.42 → P2 12.70–​12.91（​+​21.9–​23.9%）​；​math 17.29–​21.23（​接受 86.8%）</sub> | <sub>math 子集 20/​20；​P2 +​ DFlash-​2 2 轮 257.4 s vs 基线 393.4 s（​1.53×）​；​同钟 A/​B 交错</sub> | <sub><a href="https://github.com/McStudBacon/mac-llm-limits">#69 McStudBacon/​mac…</a></sub> |
| <sub>32GB</sub> | <sub>Tenstorrent Blackhole p150a 32GB GDDR6（​单卡）</sub> | <sub>TTNN v7（​Blackhole，​自定义 DRAM-​streaming 内核 +​…</sub> | <sub>BFP4-​GPTQ 目标 +​ BF16 DFlash-​2…</sub> | <sub>BFP4-​GPTQ 40.21 code /​ 32.71 prose；​INT4 40.95/​40.50…</sub> | <sub>512K DFlash-​2 41.37 tok/​s；​BFP4-​GPTQ accept 2.00/​15；​INT4 3.12–​4.00/​15；​greedy</sub> | <sub><a href="https://github.com/duycaoxyz/muse-glimmer-1.5-p150a">#70 duycaoxyz/​muse-​…</a></sub> |
| <sub>32GB</sub> | <sub>NVIDIA RTX 5090 32GB（​sm_​120，​单卡 vLLM）</sub> | <sub>vLLM 0.35 +​ 自研 SM120 FP8→FP16 注意力…</sub> | <sub>官方 NVFP4（​W4A16/​W4A4 混合）​+​ DFlash-​2（​K=​15）</sub> | <sub>c=​1 233.9–​254.4（​Math 389 /​ Vision 393）​；​c=​8 聚合 897.7</sub> | <sub>PPL 2.8216（​Top-​1 94.79% vs W4A16，​5/​5 EXACT needle）​…</sub> | <sub><a href="https://github.com/jakubjasionka/muse-glimmer-1.5-30b-rtx5090-vllm">#84 jakubjasionka</a></sub> |
| <sub>32GB</sub> | <sub>NVIDIA RTX 5090 32GB（​sm_​120a，​mengine-​rtx5090-​opt）</sub> | <sub>mengine-​rtx5090-​opt（​mengine 16 文件无损优化）</sub> | <sub>官方 NVFP4 +​ DFlash-​2（​5 分支树验证 +​ 32 GiB…</sub> | <sub>coding-​turn1 424.4（​5.54 tok/​rnd）​/​ turn2 294.1；​tg256 821–​929</sub> | <sub>CUDA 13.5；​对比 llama.cpp Q4_​K_​M 173.9 提速 2.44×；​预算 20.58 GiB</sub> | <sub><a href="https://github.com/vallejomoratomas-source/muse-glimmer-1.5-rtx5090-cuda">#101 vallejomoratoma…</a></sub> |
| <sub>48GB+</sub> | <sub>NVIDIA V100 16/​32GB（​sm80/​sm86…</sub> | <sub>native fractional_​q4 backend +​ vLLM…</sub> | <sub>Meta fractional_​q4（​native sm80/​sm86…</sub> | <sub>V100 250W single-​stream prose 160 /​ code 401 /​ counting 691 tok/​s…</sub> | <sub>⚠ 8 user aggregate；​180W  tier 141/​352/​604；​same weights 3090 lossless</sub> | <sub><a href="https://github.com/snailbrainx/muse-glimmer-1.5-sm80">#31 snailbrainx</a></sub> |
| <sub>48GB+</sub> | <sub>NVIDIA RTX PRO 6000 Blackwell Workstation 96GB…</sub> | <sub>SGLang 定制（​Wave 11，​SM120 NVFP4 KV 内核 +​ 自适应…</sub> | <sub>Meta NVFP4 QAD +​ DFlash-​2…</sub> | <sub>422.9 low /​ 342.7 high tok/​s (c=​1)​; code T0 272.9…</sub> | <sub>Wave 11：​c=​1 值为 DFlash-​2 接受后有效吞吐；​c=​64 为并发聚合不计单流；​初始化可用 VRAM 2.00 GB</sub> | <sub><a href="https://github.com/SSHdotCodes/muse-glimmer-1.5-sm120">#66 SSHdotCodes</a></sub> |
| <sub>48GB+</sub> | <sub>2× RTX 3090 24GB（​NVFP4）</sub> | <sub>LogosIsLife vLLM recipe</sub> | <sub>NVFP4 +​ Exact INT4</sub> | <sub>tool 337 /​ SQL 322 /​ code 314 /​ math 311 /​ image 307 /​ JSON 301…</sub> | <sub>structured 300+​ single-​stream；​8 stream aggregate ~520（​not single-​stream）​…</sub> | <sub><a href="https://github.com/LogosIsLife/muse-1.5-nvfp4-2x3090">#62 LogosIsLife</a></sub> |
| <sub>48GB+</sub> | <sub>2× RTX PRO B5000 +​ A4000（​4 GPU heterogeneous）</sub> | <sub>nvblink v0（​heterogeneous inference engine）</sub> | <sub>NVFP4（​official .pte）</sub> | <sub>320.0 output tok/​s（​4GPU heterogeneous）​/​ 299.8（​2× B5000 DP）</sub> | <sub>117.21 turns/​min；​3 layer prefix cache 63-​64% hit</sub> | <sub><a href="https://github.com/jbellis/nvblink">#49 jbellis/​nvblink</a></sub> |
| <sub>48GB+</sub> | <sub>NVIDIA CMP 170HX /​ A100 80GB…</sub> | <sub>amperegen v0.4.1（​裸机 C+​+​20/​CUDA 单二进制）</sub> | <sub>官方 NVFP4 +​ DFlash-​2（​50L Vision）</sub> | <sub>252.33 均值（​域均 240.05 几何）​；​pp512_​tg128 632.26 峰值；​json 315.75</sub> | <sub>mean tau 6.04；​内置 /​dashboard；​兼容 24GB+​ 显卡</sub> | <sub><a href="https://github.com/sunjeewa/Muse-Glimmer-1.5-NVFP4-CMP-170HX-amperegen">#96 sunjeewa</a></sub> |
| <sub>48GB+</sub> | <sub>NVIDIA RTX PRO 6000 Blackwell 96GB…</sub> | <sub>ExLlamaV3 +​ DFlash-​2（​agentic code）</sub> | <sub>EXL3-​SC-​QAD 1.93bpw（​6.75GB GPU，​推荐档）</sub> | <sub>248.24（​agentic code，​DFlash-​2，​2.36× 基线 105.19）</sub> | <sub>WikiText-​2 PPL 8.15（​BF16 teacher 6.04）​·​ KL med 0.143…</sub> | <sub><a href="https://github.com/Yash456k/Muse-Glimmer-1.5-30B-EXL3-ToolCal">#128 Yash456k</a></sub> |
| <sub>48GB+</sub> | <sub>NVIDIA RTX PRO 6000 Blackwell 96GB…</sub> | <sub>ExLlamaV3 +​ DFlash-​2（​agentic code）</sub> | <sub>EXL3-​SC-​ToolCal 1.88bpw（​6.59GB GPU，​超紧凑档）</sub> | <sub>222.2（​agentic code，​DFlash-​2，​2.11× 基线）</sub> | <sub>WikiText-​2 PPL 8.58 ·​ KL med 0.209 /​ mean 0.459 ·​ Top-​1 74.42%…</sub> | <sub><a href="https://github.com/Yash456k/Muse-Glimmer-1.5-30B-EXL3-ToolCal">#129 Yash456k</a></sub> |
| <sub>48GB+</sub> | <sub>4× RTX 3090 24GB（​TP4，​Full BF16 1M）</sub> | <sub>vLLM #75696 +​ PyNCCL +​ DFlash-​2</sub> | <sub>BF16（​NVFP4 drafter）</sub> | <sub>220.6 R1 /​ 148.5 C1（​Full BF16）</sub> | <sub>quality GOLD/​PASS（​99.36% comb）​；​4-​bit  tier 358.0 R1</sub> | <sub><a href="https://github.com/TheInfamousJrod/muse-glimmer-1.5-30b-sm86-sm120-tuning">#41 TheInfamousJrod</a></sub> |
| <sub>48GB+</sub> | <sub>RTX PRO 5000 72GB（​SM120，​1×）</sub> | <sub>Linux NVFP4 recipe</sub> | <sub>NVFP4 +​ MXFP8 prefill</sub> | <sub>192.54 /​ 210.95（​two-​turn coding）</sub> | <sub>32K needle passed，​ near 1M failed；​TTFT 5→853s</sub> | <sub><a href="https://github.com/joneswatw46/muse-30b-rtx5000">#46 joneswatw46</a></sub> |
| <sub>48GB+</sub> | <sub>2× Tesla V100-​SXM2 32GB（​NVLink2，​TP2）</sub> | <sub>llama.cpp e922afc6e +​ Volta patch</sub> | <sub>UD-​Q4_​K_​XL</sub> | <sub>code 191.1（​ peak 212.8）​/​ reasoning 104.3 /​ 32K 254.0 /​ 128K 224.3</sub> | <sub>C2/​C4 aggregate 172.1 /​ 174.9；​Hard IQ peak 323.8</sub> | <sub><a href="https://github.com/kukukalaz/llama-volta-glimmer">#40 kukukalaz…</a></sub> |
| <sub>48GB+</sub> | <sub>RTX PRO 6000 Blackwell 96GB（​Colab G4）</sub> | <sub>llama.cpp 76559a2 /​ vLLM 0.35.0</sub> | <sub>INT4 Q4_​K /​ Q8_​0 /​ BF16</sub> | <sub>171.86 Q4_​K+​DFlash（​peak 207.4）​；​BF16 25.2</sub> | <sub>peak aggregate 726.14 @C32（​not single-​stream）​；​32K BF16 36.66 @C4</sub> | <sub><a href="https://github.com/thehenrylabsdev/muse-glimmer-1.5-benchmark">#36 thehenrylabsdev</a></sub> |
| <sub>48GB+</sub> | <sub>AMD Strix Halo（​gfx1151，​128GB）</sub> | <sub>snailbrainx llama.cpp patches…</sub> | <sub>Q4_​K +​ DFlash-​2</sub> | <sub>lists 155.1 /​ code 64.1 /​ prose 34.7；​long context 39.1–​50.3</sub> | <sub>prefill 2.01–​2.41× vs upstream；​12,819 tok multi-​turn 67.5 vs 12.6</sub> | <sub><a href="https://github.com/snailbrainx/muse-glimmer-1.5-strix-halo">#56 snailbrainx</a></sub> |
| <sub>48GB+</sub> | <sub>NVIDIA RTX PRO 6000 Blackwell Max-​Q 96GB</sub> | <sub>TensorFold CUDA（​NVFP4 W4A4 +​ DFlash-​2）</sub> | <sub>TensorFold NVFP4 W4A4（​自定 pack）​+​ DFlash-​2</sub> | <sub>一般生成 6 题中位 145.86 tok/​s（​旧 llama.cpp Q4_​K 75.73，​1.93×）</sub> | <sub>⚠ 英日翻译 24 件 33.976 s → 22.942 s；​⚠ 自定 NVFP4 W4A4 权重，​与官方量化不混比</sub> | <sub><a href="https://github.com/rluisr/Muse-Glimmer-1.5-30B-tensorfold-receipe">#73 rluisr/​Muse-​Gli…</a></sub> |
| <sub>48GB+</sub> | <sub>2× AMD Radeon RX 7900 XTX 24GB…</sub> | <sub>llama.cpp fork（​TP2 +​ HIP P2P +​ RDNA3 验证内核）</sub> | <sub>Muse-​Glimmer 1.5 30B INT4…</sub> | <sub>C+​+​ 130.37（​固定）​/​ 韩文 prose 46.95（​固定 39.30，​+​19.4%）​…</sub> | <sub>吞吐测量，​未评测质量；​prose 输出在 300–​368 token 后分歧</sub> | <sub><a href="https://github.com/ushotmireal/muse-glimmer-rdna3">#75 ushotmireal/​mus…</a></sub> |
| <sub>48GB+</sub> | <sub>NVIDIA L40S 48GB（​sm_​89，​单卡 vLLM）</sub> | <sub>vLLM 0.35（​sparkDash 基准，​1M 上下文）</sub> | <sub>官方 NVFP4 +​ 官方 DFlash assistant（​8-​bit KV）</sub> | <sub>散文 107.05（​4 流聚合 350.67）​；​计数 354.11（​4 流聚合 977.34）</sub> | <sub>sparkDash 六类 97.1%（​QA 98.0 /​ 推理 98.5 /​ GSM8K Platinum 100）​；​1M 检索 3/​3</sub> | <sub><a href="https://github.com/gionatamettifogo/Muse-Glimmer-1.5-30B-NVFP4-NVIDIA-L40S-vLLM">#86 gionatamettifog…</a></sub> |
| <sub>48GB+</sub> | <sub>NVIDIA CMP 170HX 80GB（​GA100 sm80，​175W）</sub> | <sub>vLLM 0.35 dev（​BF16 KV…</sub> | <sub>W8A8 INT8 /​ LiberShift W8A8（​Recipe）</sub> | <sub>Recipe 40.1 @C1（​BF16 20.9 /​ W8A8 31.3）​；​C4 147.6；​C16 459.3</sub> | <sub>prefill  subject to 175W power limit；​BF16 tensor core…</sub> | <sub><a href="https://github.com/kprinssu/muse-glimmer-170hx">#53 kprinssu</a></sub> |
| <sub>48GB+</sub> | <sub>Intel Arc Pro B70（​1×）</sub> | <sub>B-​Line GPU 1.4.0（​xe-​serve  series）</sub> | <sub>INT4</sub> | <sub>23.7–​25.3</sub> | <sub>PR first-​hand measurement；​1×B70</sub> | <sub><a href="https://github.com/nxtlvlyt/b-line/pull/52">#34 nxtlvlyt/​b-​line…</a></sub> |
| <sub>48GB+</sub> | <sub>2× Intel Arc Pro B70（​SYCL/​Level-​Zero）</sub> | <sub>muse-​glimmer-​intel-​serve（​oracle-​first）</sub> | <sub>BF16 +​ Q8 DFlash-​2 assistant</sub> | <sub>18.37  pure BF16；​DFlash code 98 /​ list 157 /​ story 22</sub> | <sub>12 tests all passed；​BF16  is 2×B70；​Q8 drafter</sub> | <sub><a href="https://github.com/mjsabby/muse-glimmer-intel-serve">#52 mjsabby</a></sub> |
| <sub>48GB+</sub> | <sub>1× /​ 2× DGX Spark GB10（​TP1/​TP2）</sub> | <sub>PlusTen-​AI GB10 dedicated kernel</sub> | <sub>NVFP4（​W4A4，​GB10 dedicated kernel）</sub> | <sub>TP2 code 80.4 /​ JSON 84.3；​TP1 code 47.2（​1 agent）</sub> | <sub>TP2 4 concurrency JSON 310.9 aggregate（​not single-​stream）</sub> | <sub><a href="https://github.com/PlusTen-AI/Muse-Glimmer-1.5-TP1-2">#45 PlusTen-​AI</a></sub> |
| <sub>48GB+</sub> | <sub>NVIDIA Blackwell RTX PRO 6000 96GB…</sub> | <sub>NVIDIA Hyperflare（​Rust helios）​native…</sub> | <sub>EXL3 3.0–​5.0 bpw +​ DFlash-​2 QAT…</sub> | <sub>—（​README lists config tiers and receipts…</sub> | <sub>⚠ every figure has receipt；​4.0bpw 32GB  tier 256K ctx /​ 8 concurrency…</sub> | <sub><a href="https://github.com/aktor-lab/Muse-Glimmer-1.5-30B-Hyperflare">#32 aktor-​lab</a></sub> |
| <sub>Unified</sub> | <sub>NVIDIA DGX Spark GB10 128GB（​BARE v0.10.0…</sub> | <sub>BARE v0.10.0 /​ v0.11.1（​零 Python 裸机）</sub> | <sub>官方 NVFP4 +​ 多通道 DFlash-​2（​M=​64 宽树验证）</sub> | <sub>copy/​edit 272.0；​agentic Rust debug 91.2；​prose 71.3</sub> | <sub>FAST 模式（​co-​drafter off）​；​M=​32 -​-​nvfp4-​kv；​8,192 held-​out logit 位一致</sub> | <sub><a href="https://github.com/thefullctx/muse-glimmer-1.5-30b-bare-dgx-spark">#109 thefullctx</a></sub> |
| <sub>Unified</sub> | <sub>NVIDIA DRIVE Thor（​sm_​110a，​64 GiB 统一内存，​NVFP4）</sub> | <sub>pico-​thor v0.14.0（​纯 CUDA C+​+​20 /​ PTX）</sub> | <sub>官方 NVFP4（​W4A16 Attn /​ W4A4 MLP…</sub> | <sub>Agent 165.2 /​ JSON 111.45 /​ 深度推理 79.63 /​ 代码 53.33–​63.30 /​ 散文 38.17</sub> | <sub>贪心 100% 逐位一致；​41.10 /​ 48.57 GiB 峰值</sub> | <sub><a href="https://github.com/tu95/pico-thor">#141 tu95</a></sub> |
| <sub>Unified</sub> | <sub>Apple M5 Ultra（​512GB，​Metal 4）</sub> | <sub>self-​written EXL3/​NAX kernels…</sub> | <sub>EXL3 4.0/​3.5/​3.0/​2.5 bpw +​ Q4 NAX…</sub> | <sub>4.0 bpw spec avg 177.6 /​ structured 344.1…</sub> | <sub>⚠ 10/​10 logic、​49/​50 GSM8K、​6/​6 vision、​18/​18 structured、​0/​64 speculative…</sub> | <sub><a href="https://github.com/cantkow/muse-glimmer-15-30b-exl3-m5-ultra">#29 cantkow</a></sub> |
| <sub>Unified</sub> | <sub>Apple M5 Max 40-​core GPU 64GB…</sub> | <sub>Splax v2.1.0（​incoai/​splash v1.9.0 分支…</sub> | <sub>Meta INT4-​Q4_​K GGUF +​ DFlash-​2…</sub> | <sub>146.8–​161.3 EN coding /​ 184.1 structured /​ 101.8 T=​1.0 /​ 82.0 prose…</sub> | <sub>vs Meta 官方 M5 Max 2.64–​2.90×（​短）​/​ 2.84×（​8K）​；​69K needle 100% exact…</sub> | <sub><a href="https://github.com/rioq0w0p/splax">#67 rioq0w0p/​splax</a></sub> |
| <sub>Unified</sub> | <sub>NVIDIA DRIVE Thor（​sm_​110a，​64 GiB 统一内存，​Coder393）</sub> | <sub>pico-​thor v0.14.0（​纯 CUDA C+​+​20 /​ PTX）</sub> | <sub>Coder393-​EfficientThink…</sub> | <sub>Agent 95.52 /​ JSON 72.56 /​ 代码 42.47 /​ 散文 29.21 /​ 4 路 143.5</sub> | <sub>⚠ ⚠ 社区微调 Coder393-​EfficientThink（​Merkyor）​+​ 官方 DF2；​贪心逐位一致</sub> | <sub><a href="https://github.com/tu95/pico-thor">#142 tu95</a></sub> |
| <sub>Unified</sub> | <sub>NVIDIA DGX Spark GB10（​121.6 GiB unified memory…</sub> | <sub>vLLM 0.36 nightly（​Humming W4A16/​W4A4 +​…</sub> | <sub>Meta NVFP4 QAT（​17.4 GB）​+​ DFlash-​2…</sub> | <sub>C1 code 76.7 /​ prose 54.5 /​ reasoning 80.4 tok/​s…</sub> | <sub>C64 aggregate code 1,273.4 /​ prose 762.9；​64 concurrency 0 error…</sub> | <sub><a href="https://github.com/tonyd2wild/Muse-Glimmer-1.5-30B-NVFP4-DGX-Spark">#17 tonyd2wild</a></sub> |
| <sub>Unified</sub> | <sub>Apple M5 Max（​Pulsar 1.4.0）</sub> | <sub>Pulsar 1.4.0 +​ DFlash2 draft</sub> | <sub>4-​bit（​MLX，​text）</sub> | <sub>chat 72–​121 /​ code edits 145–​156（​Meta official 50–​55.6 reference）</sub> | <sub>2026-​12-​19 added；​ and Meta official same-​card comparison</sub> | <sub><a href="https://github.com/loopai-hq/pulsar">#59 loopai-​hq/​pulsa…</a></sub> |
| <sub>Unified</sub> | <sub>NVIDIA DGX Spark GB10（​128 GB 统一内存，​与 LFM3-​1.7B 共驻）</sub> | <sub>REXL3 /​ TensorFold 双模型共驻</sub> | <sub>Muse Glimmer 1.5 30B（​REXL3 共驻）</sub> | <sub>58.1 tok/​s 双模型同时在位（​60K 冷 +​ LFM3 加载时 36.9）</sub> | <sub>1/​1 召回；​单端口双模型共驻，​无需切换权重</sub> | <sub><a href="https://github.com/vcruz305/TWOMODELS-ONESPARK-Muse-Glimmer-1.5-and-LFM3-REXL3">#158 vcruz305</a></sub> |
| <sub>Unified</sub> | <sub>Apple M5 Pro 48GB（​MacBook Pro，​20 核 GPU）</sub> | <sub>Splash +​ DFlash 2 drafter（​12 并发）</sub> | <sub>官方 INT4-​Q4_​K GGUF +​ 官方 BF16 DFlash 2…</sub> | <sub>单流 prose 54.8 /​ code 78.7；​4 流聚合 140.6 /​ 192.8；​12 流聚合 232.7 /​ 264.6</sub> | <sub>36 GiB 内存预算；​KV 池 2,445,216 int8 tokens；​视觉开启</sub> | <sub><a href="https://github.com/vikesh-c/Muse-Glimmer-1.5-Splash-MacOS">#80 vikesh-​c</a></sub> |
| <sub>Unified</sub> | <sub>Apple M5 Max 128GB（​MIT-​CBA-​Glimmer15-​Blood）</sub> | <sub>Blood 0.0.22+​（​1.4 MB 原生 Blood +​ Apple…</sub> | <sub>Meta 官方 INT4 GGUF +​ 256K paged INT4 KV…</sub> | <sub>50.6 纯解码 /​ 48.1 端到端（​stock muse-​inference 30.9，​1.64×）​；​128 贪婪 46.39</sub> | <sub>128/​128 bit-​exact 贪婪投机一致；​11.88 GiB 可在 16GB Mac 运行；​8 客户端连续批处理</sub> | <sub><a href="https://github.com/ricfulop/MIT-CBA-Glimmer15-Blood">#120 ricfulop</a></sub> |
| <sub>Unified</sub> | <sub>AMD Strix Halo 96GiB（​Ryzen AI Max+​ 395…</sub> | <sub>llama.cpp patched Vulkan（​ub=​1024）​+​ MTP n=​1</sub> | <sub>Q4_​K GGUF（​14.60 GiB）​+​ q8_​0 KV</sub> | <sub>12 task French bench 47.1 t/​s；​ bare tg128 34.0…</sub> | <sub>⚠ n=​6 sweet spot，​n=​9  encounter Vulkan GEMM cliff…</sub> | <sub><a href="https://github.com/iamsupersocks/strix-halo-llm-bench">#24 iamsupersocks</a></sub> |
| <sub>Unified</sub> | <sub>Apple M5 Max（​official）</sub> | <sub>Meta muse-​inference /​ ExecuTorch…</sub> | <sub>INT4 QAT（​Apple Neural Accelerator）</sub> | <sub>55.6 /​ 54.8 /​ 50.0 /​ 50.0 /​ 49.8 /​ 45.8</sub> | <sub>M5 Max verified per step 8 token（​1 anchor +​ 7 drafted）​，​other devices 16</sub> | <sub><a href="https://research.meta.ai/blog/muse-glimmer-1-5">#5 Meta official…</a></sub> |
| <sub>Unified</sub> | <sub>Apple M4 Pro 24GB（​strata-​muse GSQ-​RCO-​IQ3_​S）</sub> | <sub>strata-​muse（​Strata Metal…</sub> | <sub>ISTA GSQ-​RCO-​IQ3_​S（​13.44GB）​+​ DFlash-​2…</sub> | <sub>43.1（​0K，​-​-​spec 7）​/​ 4K 26.0 /​ 32K 20.2</sub> | <sub>同 quant llama.cpp b13368 41.0（​4K T1 35.5）​；​Qwen4 GSQ-​RCO 同卡 135–​163（​本仓另列）</sub> | <sub><a href="https://github.com/RiccardoTOTI/strata-metal">#126 RiccardoTOTI</a></sub> |
| <sub>Unified</sub> | <sub>Apple M5 Pro（​512K 上下文，​muse-​inference）</sub> | <sub>muse-​inference（​ExecuTorch +​ Helion…</sub> | <sub>ExecuTorch 4-​bit（​Meta 官方）​+​ 功率感知调优</sub> | <sub>server decode 41.9（​stock 39.8，​+​5.1%）</sub> | <sub>171 条实测请求；​分组注意力使 13 全局层验证 47.8→34.9 ms；​均衡/​冷却模式降功耗 28%/​41%</sub> | <sub><a href="https://github.com/dyl-joseph/muse-inference-m5">#114 dyl-​joseph</a></sub> |
| <sub>Unified</sub> | <sub>AMD Gorgon Halo Radeon 8065S…</sub> | <sub>llama.cpp b13489 Vulkan（​Wide16 原型）</sub> | <sub>官方 INT4 Q4_​K +​ DFlash-​2…</sub> | <sub>Code 41.7→62.1（​draft-​n-​max 3→7）​/​ Reasoning 36.7→48.6 /​ Prose 23–​34</sub> | <sub>探索性单轮（​非正式基准）​；​≥8 drafts 退化到 22–​33；​11 drafts 在 12 新提示上 +​16% tok/​s</sub> | <sub><a href="https://github.com/cazlo/muse-glimmer-strix-halo-go-faster">#137 cazlo</a></sub> |
| <sub>Unified</sub> | <sub>AMD RDNA3（​gfx1100 /​ 8060S iGPU…</sub> | <sub>llama.cpp Vulkan patches…</sub> | <sub>Q4_​K GGUF（​15.686 GB）</sub> | <sub>plain tg128 41.0 tok/​s；​DFlash2 warm 90.5（​n_​max 12）​；​8060S iGPU 14.4</sub> | <sub>⚠ ROCm HIP：​pp512 979.7 /​ pp2048 994.2、​tg128 38.5、​DFlash2 92.8（​n_​max 11）</sub> | <sub><a href="https://github.com/FeliksMaks/MuseGlimmer-AMD">#23 FeliksMaks</a></sub> |
| <sub>Unified</sub> | <sub>NVIDIA DGX Spark GB10（​121.6GiB，​arm64，​~273 GB/​s）</sub> | <sub>SGLang day-​0 PR #59492 +​ cuDNN FP4 +​…</sub> | <sub>Meta NVFP4 QAT +​ DFlash-​2</sub> | <sub>SGLang single request 38–​40 tok/​s；​4 concurrency 117–​138…</sub> | <sub>tool call/​vision/​agent loop measured；​output unchanged</sub> | <sub><a href="https://github.com/dedene/Muse-Glimmer-1.5-30B-DGX-Spark">#27 dedene</a></sub> |
| <sub>Unified</sub> | <sub>Apple M5 Max 128GB（​NukeTorch Glimmer Edition 1.1）</sub> | <sub>NukeTorch（​C+​+​ /​ Metal 自研引擎）</sub> | <sub>官方 INT4（​原权重未改动）</sub> | <sub>40 项编码任务均值 177.3（​区间 128–​275；​同表 144.6 /​ 99.2 /​ 78.9）</sub> | <sub>OpenAI /​ Anthropic API 兼容；​仅使用 Meta 官方权重</sub> | <sub><a href="https://github.com/NukeTorch/Muse-Glimmer-1.5-30B-INT4">#104 NukeTorch</a></sub> |
| <sub>Unified</sub> | <sub>Apple M5 Max 64GB（​NukeTorch Glimmer Edition 2.0）</sub> | <sub>NukeTorch（​C+​+​ /​ Metal 自研引擎，​40 任务 ×3 轮）</sub> | <sub>NukeTorch 自研 4-​bit（​由 Meta 16-​bit 转换）</sub> | <sub>40 项编码任务均值 188.0（​135–​264；​同表 145.8 /​ 108.2 /​ 76.3）​；​M4 Max 95.2</sub> | <sub>thinking on，​temperature 1.0；​M4/​M5 Mac，​32GB 起</sub> | <sub><a href="https://github.com/NukeTorch/Muse-Glimmer-1.5-30B-4bit">#119 NukeTorch</a></sub> |
| <sub>Unified</sub> | <sub>2× NVIDIA DGX Spark GB10（​121GiB unified…</sub> | <sub>llama.cpp TP2（​layer split）</sub> | <sub>Meta INT4 Q4_​K（​~14.59 GiB）​+​ DFlash-​2</sub> | <sub>TP2+​DFlash2 code 68.9–​146.0 /​ reasoning 76.4–​93.1…</sub> | <sub>weights per card 7.65 GiB；​8K 8 concurrency 64.1 tok/​s</sub> | <sub><a href="https://github.com/floriandewes/Muse-Glimmer-1.5-30B-2DGX-Sparks">#26 floriandewes</a></sub> |
| <sub>Unified</sub> | <sub>Apple M5 Max 128GB（​自研 Metal 4 单模型服务器）</sub> | <sub>自研 Metal 4 引擎（​不链接 llama.cpp/​ggml）</sub> | <sub>GGUF UD-​Q4_​K_​XL /​ Q8_​0…</sub> | <sub>带 DFlash drafter 38–​156（​代码）​；​无 drafter 17–​30（​Q8_​0 17 /​ UD-​Q4_​K_​XL 30…</sub> | <sub>M5 Max 2026-​12-​19 chat API 实测（​reasoning_​effort=​low）​；​三档 GGUF；​无质量评测</sub> | <sub><a href="https://github.com/timtaranov/muse-glimmer-1.5-30B-metal">#74 timtaranov/​muse…</a></sub> |
| <sub>Unified</sub> | <sub>NVIDIA DGX Spark GB10（​sm_​121a）​/​ RTX 5090…</sub> | <sub>PorkiPi /​ obliterated-​dflash2-​qat…</sub> | <sub>OBLITERATED Muse Glimmer +​ 1.84 GiB…</sub> | <sub>33.02 tok/​s 20 题均值（​+​15.64%；​agentic 编码 51.38 /​ 峰 59.37；​tg512 104.00）</sub> | <sub>⚠ ⚠ OBLITERATUS 去审查衍生；​全 202,048 词表 KL 约束 +​ 差分 LR/​FP32 EMA；​草稿权重冻结 bit-​for-​bit</sub> | <sub><a href="https://github.com/ishtihoss/obliterated-dflash2-qat">#157 ishtihoss</a></sub> |
| <sub>Unified</sub> | <sub>AMD Strix Halo（​gfx1151，​128GB unified memory）</sub> | <sub>Gufo +​ GGML ROCm extension</sub> | <sub>Q4_​K GGUF +​ Gufo extension</sub> | <sub>code 15.2 → 87.3、​math 15.2 → 88.8、​prose 15.2 → 26.0 tok/​s…</sub> | <sub>⚠ Gufo engine extension</sub> | <sub><a href="https://github.com/franzmoca/muse-glimmer-gufo-extension">#25 franzmoca</a></sub> |
| <sub>Unified</sub> | <sub>AMD Ryzen AI 9 H365 +​ Radeon 880M 核显…</sub> | <sub>llama.cpp Vulkan iGPU…</sub> | <sub>官方 INT4-​Q4_​K +​ g3ortega abliteration…</sub> | <sub>25.65 tok/​s tool-​calling（​长上下文 23.42，​coding 12.29；​无草稿约 2.7）</sub> | <sub>⚠ DFlash 接受率 87.83% /​ 87.24% /​ 64.95%；​⚠ g3ortega 去审查 LoRA 衍生权重；​热漂移复测 11.89</sub> | <sub><a href="https://github.com/moyanshuai/muse-glimmer-1.5-30b-igpu-windows">#146 moyanshuai</a></sub> |
| <sub>Unified</sub> | <sub>Apple M2 Pro 16GB（​200 GB/​s…</sub> | <sub>oMLX +​ oQe WLS MLX +​ MLX DFlash-​2 drafter…</sub> | <sub>oQe WLS MLX（​imatrix-​weighted 2/​3-​bit）​+​…</sub> | <sub>tool call 34.0、​reasoning 29.7、​math 27.4、​Python code 22.1 tok/​s…</sub> | <sub>⚠ tool/​math/​code functional test PASS；​oQe 10.8G PPL 8.40 vs Q8_​0 7.77…</sub> | <sub><a href="https://github.com/VibeCodyH/glimmer15-16gb-mac">#21 VibeCodyH</a></sub> |
| <sub>Unified</sub> | <sub>AMD Strix Halo 128GB（​GMKtec EVO-​X2…</sub> | <sub>llama.cpp HIP /​ Vulkan（​DFlash-​2 长度 4）</sub> | <sub>官方 INT4 Q4_​K（​15.7GB）​+​ DFlash-​2</sub> | <sub>21.8 HIP /​ 23.1 Vulkan（​带草稿）​；​无草稿 13.2；​32K 20.8 /​ 512K 14.4</sub> | <sub>200 ShareGPT prompt，​T1.0/​top_​p 0.95/​top_​k 64…</sub> | <sub><a href="https://github.com/nabe2030/muse-glimmer-1.5-ryzen-ai-max-395">#136 nabe2030</a></sub> |
| <sub>Unified</sub> | <sub>Apple M4 Max（​mlx-​vlm，​oQ5e 5-​bit 混精）</sub> | <sub>mlx-​vlm（​Neywa-​Labs build…</sub> | <sub>mogra-​ai oQ5e（​~5-​bit mixed-​precision）</sub> | <sub>text 19.74 /​ image 19.24 /​ JSON 18.88 tok/​s（​generation_​tps）</sub> | <sub>smoke：​text/​image/​JSON 输出通过；​oQ6e 对照 text 7.04（​重跑 JSON）​；​结果在 results/</sub> | <sub><a href="https://github.com/bhargavms/muse-glimmer-mlx">#71 bhargavms/​muse-​…</a></sub> |
| <sub>Unified</sub> | <sub>Apple M5 Pro Mac mini 64GB（​307 GB/​s，​macOS 27.2.1）</sub> | <sub>llama.cpp 4-​bit（​author measurement，​temp 0…</sub> | <sub>llama.cpp 4-​bit INT4 Q4_​K（​Meta QAT GGUF）</sub> | <sub>18.23 tok/​s@512 /​ 12.80 tok/​s@128K；​DFlash2 vision check 71.85…</sub> | <sub>Fixed Quality Suite v1 50/​50（​math 20/​20、​code 10/​10、​IF 10/​10、​tool 5/​5、​32K…</sub> | <sub><a href="https://huggingface.co/datasets/pratikgx/muse-glimmer-15-30b-m5-pro-mac-mini-bench">#6 pratikgx</a></sub> |
| <sub>Unified</sub> | <sub>Apple Mac（​oMLX pinned build）</sub> | <sub>avifenesh glimmer15-​mac-​recipe…</sub> | <sub>4-​bit</sub> | <sub>median 17.4 tok/​s（​5  turn session）</sub> | <sub>64K  cold/​warm comparison；​pinned build version see README</sub> | <sub><a href="https://github.com/avifenesh/glimmer15-mac-recipe">#58 avifenesh</a></sub> |
| <sub>Unified</sub> | <sub>Apple M5 Pro Mac mini 64GB（​MLX 4-​bit）</sub> | <sub>MLX 4-​bit（​three-​build comparison by same…</sub> | <sub>MLX 4-​bit（​Meta QAD INT4）</sub> | <sub>14.97 tok/​s@512 /​ 12.07 tok/​s@128K</sub> | <sub>Fixed Quality Suite v1 50/​50（​ and llama.cpp/​8-​bit both full score）</sub> | <sub><a href="https://huggingface.co/datasets/pratikgx/muse-glimmer-15-30b-m5-pro-mac-mini-bench">#7 pratikgx</a></sub> |
| <sub>Unified</sub> | <sub>Apple M1 Pro（​Apple Silicon，​Metal 4.0…</sub> | <sub>pewter（​Rust +​ 直连 Apple Metal…</sub> | <sub>Unsloth UD-​Q4_​K_​XL GGUF…</sub> | <sub>14.09 tok/​s 3 域均值（​14.72 cool；​math 18.49；​-​-​glimmer-​low-​ram 6.87）</sub> | <sub>低内存 NVMe 流式 11.05 GB Metal /​ 0.90 GB Phys；​自定义 Q4_​K Metal 核 175–​181.5 GB/​s</sub> | <sub><a href="https://github.com/dchuk/pewter">#150 dchuk</a></sub> |
| <sub>Unified</sub> | <sub>Apple M1 Mac mini 16GB</sub> | <sub>MLX +​ self-​written Metal kernels +​…</sub> | <sub>selective EXL3：​12  layers 4-​bit +​ 40…</sub> | <sub>13 short prompt three runs 10.21 tok/​s；​DFlash2 10.51（​baseline 4.56）​…</sub> | <sub>⚠ DFlash2 vs baseline token sequence exactly identical（​5 prompt）</sub> | <sub><a href="https://github.com/atbender/glimmer-1.5-16gb-mac">#22 atbender</a></sub> |
| <sub>Unified</sub> | <sub>Apple M5 Pro Mac mini 64GB（​MLX 8-​bit）</sub> | <sub>MLX 8-​bit（​three-​build comparison by same…</sub> | <sub>MLX 8-​bit oQ8e（​~8.98 bpw…</sub> | <sub>9.83 tok/​s@512 /​ 8.61 tok/​s@128K（​slower when warm…</sub> | <sub>⚠ Fixed Quality Suite v1 50/​50；​8-​bit no quality gain</sub> | <sub><a href="https://huggingface.co/datasets/pratikgx/muse-glimmer-15-30b-m5-pro-mac-mini-bench">#8 pratikgx</a></sub> |
| <sub>Unified</sub> | <sub>Apple M5 Ultra 96GB（​64  kernel GPU，​macOS 27.2）</sub> | <sub>ExecuTorch a1430ab +​ Helion  kernel…</sub> | <sub>INT4 QAD /​ Q8_​0</sub> | <sub>INT4 Helion 67.2 @32k（​vs no kernel 41.1）​；​Q8_​0 78.9 @32k</sub> | <sub>12/​12 coding correct；​peak RAM INT4 17.9GB vs Q8_​0 36.3GB</sub> | <sub><a href="https://github.com/pytorch/executorch/issues/27085">#48 pytorch/​executo…</a></sub> |
| <sub>Unified</sub> | <sub>NVIDIA DGX Spark GB10 128GB（​单台，​TensorFold）</sub> | <sub>TensorFold（​Zig 0.17 sm_​121）​+​ NVFP4 CUDA 内核</sub> | <sub>官方 ModelOpt NVFP4 +​ 官方 DFlash-​2…</sub> | <sub>C1 52.9 /​ C2 49.8 每流（​聚合 88.9）​/​ C4 42.9 每流（​聚合 153.9）​prose</sub> | <sub>SparkDash prose 基准（​temp 1，​thinking on）​；​TTFT 4K 976 ms；​未附质量评测</sub> | <sub><a href="https://github.com/MiaAI-Lab/Muse-Glimmer-1.5-DGX-Spark">#77 MiaAI-​Lab</a></sub> |
| <sub>Unified</sub> | <sub>NVIDIA DGX Spark GB10 128GB（​SGLang 调优）</sub> | <sub>SGLang +​ DFlash-​2（​1M 上下文调优）</sub> | <sub>官方 NVFP4 +​ 官方 DFlash-​2（​BF16 KV）</sub> | <sub>C1 coding 49.7（​每流中位 50.8，​TTFT 243 ms）​；​C4 164.4；​C8 聚合 300.0（​每流 45.1）</sub> | <sub>0 错误；​needle PASS；​空闲 CPU ~1.9%；​最低可用统一 RAM 21.1 GiB</sub> | <sub><a href="https://github.com/AdrianBinDC/Muse-Glimmer-1.5-30B-NVFP4-SGLang-DGX-Spark">#91 AdrianBinDC</a></sub> |
| <sub>Unified</sub> | <sub>Apple M4 Pro 24GB（​strata-​muse UD-​IQ3_​M）</sub> | <sub>strata-​muse（​Strata Metal…</sub> | <sub>Unsloth UD-​IQ3_​M（​12GB）​+​ DFlash-​2…</sub> | <sub>0K 36.5 /​ 4K 25.1 /​ 32K 20.2（​DFlash-​2 -​-​spec 7）​；​-​-​spec 0 为 13.1</sub> | <sub>同卡 llama.cpp b13368（​0K n_​max=​6）​30.2–​34.4；​strata-​muse +​13.9% /​ +​20.9%…</sub> | <sub><a href="https://github.com/RiccardoTOTI/strata-metal">#125 RiccardoTOTI</a></sub> |
| <sub>Server</sub> | <sub>NVIDIA DGX Spark GB10 128GB（​sm_​121，​SLOTS=​4）</sub> | <sub>rexl3-​serve（​REXL3 SAGE EXL3 引擎…</sub> | <sub>SAGE-​REXL3 4.38 bpw +​ DFlash-​2 4.00 bpw…</sub> | <sub>160.23 单流（​wall 157.62）​；​C=​2 greedy 73.48 /​ C=​4 129.12…</sub> | <sub>SixCat v0.9.0 challenge-​v2 64K：​80.83%（​97/​120）​、​0 幻觉…</sub> | <sub><a href="https://github.com/vcruz305/Meta-Muse-Glimmer-1.5-SAGE-REXL3-recipe">#68 vcruz305 SAGE-​R…</a></sub> |
| <sub>Server</sub> | <sub>NVIDIA A100（​official）</sub> | <sub>Meta muse-​inference（​blog official table）</sub> | <sub>INT4/​NVFP4 QAT</sub> | <sub>218.8 /​ 216.7 /​ 212.3 /​ 202.1 /​ 175.3 /​ 114.9</sub> | <sub>datacenter reference</sub> | <sub><a href="https://research.meta.ai/blog/muse-glimmer-1-5">#3 Meta official…</a></sub> |
| <sub>Server</sub> | <sub>AMD MI300X（​official，​AMD desktop proxy）</sub> | <sub>Meta muse-​inference（​blog official table）</sub> | <sub>INT4/​NVFP4 QAT</sub> | <sub>160.0 /​ 159.8 /​ 144.3 /​ 134.7 /​ 117.8 /​ 81.1</sub> | <sub>official note MI300X as AMD desktop GPU proxy</sub> | <sub><a href="https://research.meta.ai/blog/muse-glimmer-1-5">#4 Meta official…</a></sub> |
| <sub>Server</sub> | <sub>Google Colab TPU v6e-​1（​Trillium，​31.24GiB）</sub> | <sub>trillengine（​Maya+​Basalt+​vLLM-​TPU overall）</sub> | <sub>INT4（​100% all-​in-​HBM）</sub> | <sub>64.7 single-​stream（​15.45ms/​tok）​；​Astra Tree M32 521.7 math…</sub> | <sub>100% output identical（​math/​code/​JSON/​explanation）​；​20× vs naive…</sub> | <sub><a href="https://github.com/novagwamrtx-hub/trillengine">#51 novagwamrtx-​hub…</a></sub> |
| <sub>Server</sub> | <sub>NVIDIA DGX Spark GB10（​128GB unified memory，​BF16）</sub> | <sub>vLLM 0.35.0（​BF16 weights）</sub> | <sub>BF16</sub> | <sub>17–​22（​ with drafter）​/​ 4.3（​ no drafter）</sub> | <sub>same greedy test drafter 4× speedup；​NVFP4 built on vLLM 0.35.0 load failure</sub> | <sub><a href="https://github.com/janaavula/Muse-Glimmer-1.5-DGX-Spark">#44 janaavula</a></sub> |
| <sub>Server</sub> | <sub>Ascend 950PR 128GB HiBL（​arch35，​1×）</sub> | <sub>SGLang NPUGraph +​ TileLang  kernel</sub> | <sub>BF16 /​ online MXFP8</sub> | <sub>BF16 27.16 /​ BF16+​DFlash 131.57 /​ MXFP8+​DFlash 258.75（​peak 374.2）</sub> | <sub>GSM8K 10/​10；​greedy parity EXACT；​c=​32 aggregate 899.84</sub> | <sub><a href="https://github.com/sgl-project/sglang/issues/59629">#35 sgl-​project/​sgl…</a></sub> |
| <sub>Server</sub> | <sub>NVIDIA DGX Spark GB10（​NVFP4 +​ DFlash-​2）</sub> | <sub>vLLM +​ Meta official DFlash-​2 drafter</sub> | <sub>NVFP4 QAT</sub> | <sub>no drafter 14.7 → DFlash-​2 15 draft 44.7–​45.4（​~3.1×）​；​8 draft 35.7</sub> | <sub>per prompt 34（​prose）​–​77（​code）​；​average acceptance 2–​4 token/​step…</sub> | <sub><a href="https://github.com/abhishek085/Muse-Glimmer-1.5-30B-DGX-Spark">#60 abhishek085</a></sub> |
| <sub>Server</sub> | <sub>NVIDIA DGX Spark GB10（​multi-​session agent）</sub> | <sub>spark-​muse-​recipe（​ Atlantis engine）</sub> | <sub>NVFP4</sub> | <sub>1 session 53 /​ 4 session 26–​28 /​ 8 session 19 each</sub> | <sub>comparison baseline 1 session 29–​38、​4 session 17–​18…</sub> | <sub><a href="https://github.com/edihasaj/spark-muse-recipe">#61 edihasaj</a></sub> |
| <sub>Server</sub> | <sub>official baseline（​AA Intelligence Index v5.0.2）</sub> | <sub>Meta official evaluation…</sub> | <sub>BF16 original weights</sub> | <sub>—（​quality score）</sub> | <sub>AA intelligence index 34；​DeepSWE v1.1 74.1；​Terminal-​Bench 4.1 34.9…</sub> | <sub><a href="https://huggingface.co/meta-models/Muse-Glimmer-1.5-30B">#13 Meta official…</a></sub> |
| <sub>Multi-GPU</sub> | <sub>2× RTX 3090 24GB（​NVLink，​240W，​TP2）</sub> | <sub>vLLM PR #75696 +​ glimmer_​q4 plugin +​…</sub> | <sub>Meta fractional INT4…</sub> | <sub>code 553 tok/​s@C1 /​ 854@C16；​tool 524；​prose 129@C1 /​ 281@C16</sub> | <sub>prompt suite 27/​28 passed；​8K–​200K  needle 6/​6 hit…</sub> | <sub><a href="https://github.com/tonyd2wild/Muse-Glimmer-1.5-30B-vLLM-2x-RTX3090">#9 tonyd2wild</a></sub> |
| <sub>Multi-GPU</sub> | <sub>2× RTX 3090 24GB（​NVLink，​TP2，​prefill  tier）</sub> | <sub>vLLM PR #75696 +​ glimmer_​q4，​TIER=​prefill</sub> | <sub>Meta fractional INT4 +​ BF16 KV…</sub> | <sub>code 387 tok/​s@C1 /​ 844@C16（​interference from other traffic on…</sub> | <sub>needle 4/​4（​8K–​100K）​；​fastest tier for single long-​document task</sub> | <sub><a href="https://github.com/tonyd2wild/Muse-Glimmer-1.5-30B-vLLM-2x-RTX3090">#10 tonyd2wild</a></sub> |
| <sub>Multi-GPU</sub> | <sub>2× NVIDIA RTX 3090 24GB（​TP2，​Silex）</sub> | <sub>silex（​C+​+​20 /​ CUDA 零依赖引擎）</sub> | <sub>官方 NVFP4 safetensors（​原权重未转换，​无损）</sub> | <sub>coding 325 中位 /​ 438 峰值；​1×3090 为 250（​U4xS8）​/​ 222（​无损 NVFP4）</sub> | <sub>KL 3.0e-​5 vs FP32 参考；​11,889 token /​ 38.7 s；​同仓 Qwen4 458–​491</sub> | <sub><a href="https://github.com/rafaelkupper/silex">#100 rafaelkupper</a></sub> |
| <sub>Multi-GPU</sub> | <sub>2× NVIDIA RTX 4070 Ti 12GB（​PCIe 2P2，​vLLM）</sub> | <sub>vLLM +​ FlashInfer PCIe all-​reduce 补丁</sub> | <sub>官方 NVFP4 +​ DFlash-​2（​FlashInfer PCIe…</sub> | <sub>单 agent code 191.2（​stock 50.6）​；​4 并发 494.3 聚合（​单流不入图）</sub> | <sub>双 12GB 卡；​词表表在 CPU 内存构建省 2.5 GiB/​卡；​需 P2P</sub> | <sub><a href="https://github.com/TheMaslowsDilemma/vllm-dual-4070ti">#102 TheMaslowsDilem…</a></sub> |
| <sub>Multi-GPU</sub> | <sub>2× NVIDIA RTX 3080 20GB（​PYNCCL 卡间通信）</sub> | <sub>vLLM TP2（​NVFP4 调优）</sub> | <sub>官方 NVFP4</sub> | <sub>145 tok/​s 多轮对话实际平均（​总输出吞吐 86.30–​253.39 区间）</sub> | <sub>PYNCCL 卡间通信；​单卡 20GB ×2 实测</sub> | <sub><a href="https://github.com/ackerx/vllm-tp2-muse-glimmer-3080_20gx2">#154 ackerx</a></sub> |
| <sub>Multi-GPU</sub> | <sub>2× NVIDIA RTX 2080 Ti 22GB（​NVLink NV2，​SM75）</sub> | <sub>SGLang v1.0.1（​SM75 W8A16 CUDA WMMA +​ 图内…</sub> | <sub>Q8_​0 GGUF +​ Q8 草稿 +​ 自研 Q8 KV +​ DFlash2</sub> | <sub>code/​JSON 高接受场景最高 96（​非投机基线 ~30）</sub> | <sub>1.8B ViT-​G/​14 视觉塔常驻 CPU 内存 0 显存；​turing_​unlock 解锁 FP16 Tensor Core</sub> | <sub><a href="https://github.com/guanlan2/sglang-muse-glimmer-2080ti-dflash">#107 guanlan2</a></sub> |
| <sub>Multi-GPU</sub> | <sub>2× RTX 3090 24GB（​NVLink，​layer split）</sub> | <sub>llama.cpp master a4e65a86 +​ PR…</sub> | <sub>Meta INT4 QAT Q4_​K GGUF…</sub> | <sub>tool 259/​260 ·​ code 231/​215 ·​ reasoning 189 ·​ prose 88 tok/​s…</sub> | <sub>80K needle hit；​vision OCR→JSON/​shape count/​multi-​image、​parallel/​nested tool…</sub> | <sub><a href="https://github.com/tonyd2wild/Muse-Glimmer-1.5-30B-2x-RTX3090">#11 tonyd2wild…</a></sub> |
| <sub>Multi-GPU</sub> | <sub>2× NVIDIA Tesla T4 16GB（​sm_​75，​70W…</sub> | <sub>llama.cpp 补丁（​Turing mmq-​few.cu +​ DFlash-​2…</sub> | <sub>IQ4_​XS +​ DFlash-​2（​CUDA Graphs 关闭）</sub> | <sub>60s 热稳定 97.8（​code 76.7 /​ json 146.6 /​ math 92.3）​；​预热 101.8…</sub> | <sub>76°C 热稳定；​每卡 12.6 GiB；​禁用 DFlash-​2 CUDA Graphs（​接受率 87.7→55.5）</sub> | <sub><a href="https://github.com/noobed-max/llama-cpp-t4-glimmer">#99 noobed-​max</a></sub> |
| <sub>Multi-GPU</sub> | <sub>RTX 4060 Ti 16GB +​ RTX 5060 Ti 16GB（​TP2）</sub> | <sub>vLLM Docker vllm/​vllm-​openai:muse-​glimmer-​…</sub> | <sub>官方 NVFP4 +​ DFlash-​2</sub> | <sub>chat 60.0–​60.3 /​ coding 105.0</sub> | <sub>32 GB 总显存；​同机 Qwen4 73.8、​Nemotron Cascade-​3 中位 98.31</sub> | <sub><a href="https://github.com/chuckajones-collab/local-ai-tuning-rtx-4060-ti-5060-ti">#111 chuckajones-​col…</a></sub> |
| <sub>Multi-GPU</sub> | <sub>2× Intel Arc B580 12GB（​TP=​2，​PCIe x1）</sub> | <sub>xe-​serve v0.18.0（​Intel Xe2 Level Zero 原生）</sub> | <sub>W4A8 QAT +​ DFlash-​2（​K=​5）​+​ 256K int4 KV</sub> | <sub>51.6–​69.4（​最高 86.8）​；​16K in/​out 50.5；​32K in/​out 50.8</sub> | <sub>9.07/​9.07 GiB 每卡（​-​-​no-​vision）​；​PCIe x8/​x16 同配置 ~120–​165（​scaled）</sub> | <sub><a href="https://github.com/mrelmida/b580-xeserve-cookbook">#122 mrelmida</a></sub> |
| <sub>Multi-GPU</sub> | <sub>2× NVIDIA RTX 2080 Ti 22GB（​sm_​75，​280W，​TP2）</sub> | <sub>LaJiLao（​C+​+​17/​CUDA，​纯原生无 Python）</sub> | <sub>Unsloth UD-​Q4_​K_​XL +​ DFlash2 Q4_​K</sub> | <sub>单 token 46.5 /​ DFlash2 高接受 ~288（​128 token）</sub> | <sub>短上下文贪心单并发；​同仓 Qwen4 另列（​200.68）</sub> | <sub><a href="https://github.com/HeisenbergUwU/LaJiLao">#135 HeisenbergUwU</a></sub> |
| <sub>Multi-GPU</sub> | <sub>2× AMD Vega 20 gfx906（​Radeon Pro VII…</sub> | <sub>VegaPulse v1.4.0（​C+​+​20/​HIP…</sub> | <sub>36B Aligned Q4_​W64 +​ Fused Inter-​Layer…</sub> | <sub>56.58（​17.67 ms/​tok，​2.61 tok/​step；​v1.4.0 峰值）</sub> | <sub>较基线 llama.cpp 37.9 +​49.3%；​PP=​2 +​ DFlash-​2 36.76（​128 tok）​…</sub> | <sub><a href="https://github.com/stopcrim007-dot/VegaPulse">#147 stopcrim007-​dot</a></sub> |
| <sub>Multi-GPU</sub> | <sub>AMD Radeon VII 16GB +​ Instinct MI50 16GB（​gfx906）</sub> | <sub>Scream engine-​mg（​HIP/​gfx906 自研 HFMA2/​f16…</sub> | <sub>INT4 +​ DFlash-​2 drafter…</sub> | <sub>DFlash-​2 79–​135（​实测 121.6）​/​ 无草稿 58–​60</sub> | <sub>每卡 15.1 GiB（​含草稿）​；​对照 2×P100 52 无草稿 /​ 85–​94 有草稿；​约 4× llama.cpp</sub> | <sub><a href="https://github.com/tyrvidarBUB/Scream_MG_GFX906">#112 tyrvidarBUB</a></sub> |
| <sub>12GB</sub> | <sub>NVIDIA RTX 3060 12GB（​muse-​fast60）</sub> | <sub>muse-​fast60（​llama.cpp CUDA 补丁 +​ DFlash2）</sub> | <sub>IQ2 38c +​ DFlash2</sub> | <sub>writing 中位 51.28；​Python pooled 96.50；​LRU 126.72（​空 1M 窗口）</sub> | <sub>自适应稀疏刷新 +​ CUDA Graphs；​1M 窗口适配 12GB 卡</sub> | <sub><a href="https://github.com/razorbladekisses/muse-fast60">#106 razorbladekisse…</a></sub> |
| <sub>12GB</sub> | <sub>NVIDIA RTX 3060 12GB（​sm_​86，​256K）</sub> | <sub>llama.cpp e922afc 自定义 sm_​86 MMVQ 内核 +​ 256K</sub> | <sub>AtomicChat IQ3_​XXS GGUF…</sub> | <sub>prose greedy 34.89–​44.63 /​ xhigh 24.52–​24.85…</sub> | <sub>17/​18 客观题；​120K needle 3/​3；​5/​5 bit-​identical；​峰值 12,016 MiB</sub> | <sub><a href="https://github.com/0xVirlx/muse-glimmer-1.5-rtx3060-12gb">#79 0xVirlx</a></sub> |
| <sub>11GB</sub> | <sub>NVIDIA RTX 2080 Ti 11GB（​Turing sm_​75，​WSL2 Linux）</sub> | <sub>HDLab Lightning Turing fork（​sm_​75 适配）</sub> | <sub>FITQ 1.0 t2（​t3 41.4 NoDraft）</sub> | <sub>61.7 tok/​s NoDraft（​3 次中位；​t3 41.4）</sub> | <sub>llama.cpp IQ3_​XXS 对照 23.37 decode /​ 834.3 prefill @P=​512…</sub> | <sub><a href="https://github.com/larrabee-kor/hdlab-Lightning-2080ti">#144 larrabee-​kor</a></sub> |
| <sub>10GB</sub> | <sub>NVIDIA CMP 90HX 10 GiB（​10GB 单卡，​Strata）</sub> | <sub>Strata（​89,482 输入 token 单请求）</sub> | <sub>Muse Glimmer 1.5 30B…</sub> | <sub>43.6（​生成 83 token；​三个预热轮保持 0.5 tok/​s 内）</sub> | <sub>3 个审计 key 全部召回；​DFlash Q4_​K @128K 移 1,011 FFN 组到 CPU 仅 1.8 tok/​s</sub> | <sub><a href="https://github.com/sshamanello/muse-glimmer-strata">#155 sshamanello</a></sub> |

## TL;DR

- **32GB single GPU -> RTX 5090 INT4 + DFlash2**: official 271.8 tok/s @128 input, still 182.7 at 128K ([Meta blog](https://research.meta.ai/blog/muse-glimmer-1-5)).
- **DFlash-2 gain depends on scenario**: draft acceptance code 45–51% / tool 57–61% / prose only 12–14%; the 88->215 jump is on high-repetition code ([tonyd2wild](https://github.com/tonyd2wild/Muse-Glimmer-1.5-30B-2x-RTX3090)).
- **1M context comes from KV quantization**: 13 global layers use q4_1, 1M KV only 4.06 GiB (13.0 GiB at f16), fits two 3090s ([tonyd2wild](https://github.com/tonyd2wild/Muse-Glimmer-1.5-30B-2x-RTX3090)).
- **On Mac, llama.cpp Q4_K is fastest**: M5 Pro 64GB 18.23 tok/s @512; all three builds (llama.cpp / MLX 4-bit / MLX 8-bit) fit full 1M KV and score 50/50 on the quality suite ([pratikgx](https://huggingface.co/datasets/pratikgx/muse-glimmer-15-30b-m5-pro-mac-mini-bench)).
- **Unsloth UD-Q4_K_XL 170 tok/s @RTX 5090**: 15.69 GB, 99.90% weights exact vs Meta QAT checkpoint; UD 13-tier Top-1 88.87–98.60% ([Unsloth](https://unsloth.ai/docs/models/muse-glimmer)).
- **Official AA index 34 / DeepSWE 74.1**: 15 of 17 benchmarks are best-in-class; 66.2K output tokens/task, 68% fewer than Qwen4-35B-A3B (205.1K) ([Meta card](https://huggingface.co/meta-models/Muse-Glimmer-1.5-30B)).
- **Apache 2.0**: weights and the muse-inference engine are open source and commercially usable.
- **Community first-hand runs across 7 platforms** (142 runs, twelve sweeps): NVIDIA / Apple / AMD / Intel / Ascend NPU / Google TPU / server cards. Representative: RTX 5090 NVFP4 full-1M 341-376 ([mxfp0](https://github.com/mxfp0/Muse-Glimmer-1.5-30B-NVFP4-RTX-5090)), RTX 5090 native CUDA 428 ([filliptm](https://github.com/filliptm/muse-glimmer-cuda)), V100 16GB full-VRAM DFlash 331 ([VoltaXceed](https://github.com/wjsghk7664/VoltaXceed-Dense)), Intel Arc B70 DFlash 98 ([mjsabby](https://github.com/mjsabby/muse-glimmer-intel-serve)), Ascend 950 NPU 258.8 ([SGLang](https://github.com/sgl-project/sglang/issues/59629)), Google TPU v6e-1 64.7 ([trillengine](https://github.com/novagwamrtx-hub/trillengine)), M5 Ultra Helion 67.2 ([executorch](https://github.com/pytorch/executorch/issues/27085)) - [wave 1](assets/community/github-2026-12-19/README.md) / [wave 2](assets/community/github-2026-12-19b/README.md) / [wave 3](assets/community/github-2026-12-20/README.md). · `assets/community/github-2026-12-20b/` · `assets/community/github-2026-12-20c/`

**Aliases:**

| Form | Meaning |
| --- | --- |
| `Muse-Glimmer-1.5-30B` | Official HF repo name (BF16 full precision) |
| `Muse Glimmer 1.5` | Official product name (Meta Superintelligence Labs) |
| `Muse-Glimmer-1.5-30B-GGUF` | Official GGUF (INT4 Q4_K + mmproj + DFlash-2 drafter) |
| `Muse-Glimmer-1.5-30B-NVFP4` | Official NVFP4 QAT (Blackwell) |
| `Muse-Glimmer-1.5-30B-INT4` | Official INT4 QAT (for engine authors / custom converters) |

### Key charts: author & community benchmarks

Per-tier quality cost in section 2; cross-model quality in the panorama above and [decision tool](assets/decision.html). The 8 charts below mirror the layout of the sister repos, with data from all 83 first-hand runs in this repo (Meta official / Unsloth / pratikgx / tonyd2wild plus 14 community repos - see the full detail table below and [BENCHMARKS](assets/BENCHMARKS.md)).

**1) Concurrent requests vs per-request speed**

<picture><source media="(prefers-color-scheme: dark)" srcset="assets/author/dark/concurrency.svg"><img src="assets/author/concurrency.svg" alt="Concurrency"></picture>

**2) Decode speed by scenario**

<picture><source media="(prefers-color-scheme: dark)" srcset="assets/author/dark/decode-by-scenario.svg"><img src="assets/author/decode-by-scenario.svg" alt="Decode by scenario"></picture>

**3) Engine selection**

<picture><source media="(prefers-color-scheme: dark)" srcset="assets/author/dark/engine-decision.svg"><img src="assets/author/engine-decision.svg" alt="Engine selection"></picture>

**4) DFlash-2 speculative decoding on/off**

<picture><source media="(prefers-color-scheme: dark)" srcset="assets/author/dark/mtp-on-off.svg"><img src="assets/author/mtp-on-off.svg" alt="DFlash-2 on off"></picture>

**5) Prefill by prompt length**

<picture><source media="(prefers-color-scheme: dark)" srcset="assets/author/dark/prefill-by-length.svg"><img src="assets/author/prefill-by-length.svg" alt="Prefill by length"></picture>

**6) Public benchmark comparison**

<picture><source media="(prefers-color-scheme: dark)" srcset="assets/author/dark/public-benchmark-comparison.svg"><img src="assets/author/public-benchmark-comparison.svg" alt="Public benchmark comparison"></picture>

**7) Quantization accuracy vs VRAM**

<picture><source media="(prefers-color-scheme: dark)" srcset="assets/author/dark/quant-accuracy-vram.svg"><img src="assets/author/quant-accuracy-vram.svg" alt="Quant accuracy vs VRAM"></picture>

**8) VRAM budget**

<picture><source media="(prefers-color-scheme: dark)" srcset="assets/author/dark/vram-budget.svg"><img src="assets/author/vram-budget.svg" alt="VRAM budget"></picture>

> Model: Muse Glimmer 1.5 (open-sourced 2026-12-18, Apache 2.0)
> Architecture: 29.6B dense (incl. ~1.8B ViT-G/14 perception encoder), 52 layers, GQA 32Q/2KV, 3:1 local/global attention, native 1M+ context, text + image + video input
> This repo indexes public benchmarks across quant tiers, hardware and engines. Full data and sources in [BENCHMARKS.md](assets/BENCHMARKS.md).

## 1. First: 24GB selection

The 24GB card (RTX 4090 / RX 7900 XTX / Arc Pro B60) is an official consumer tier: **weights + 1M KV ~22.1 GiB (INT4 QAT), plus 2.5–3.5 GiB compute/activation buffers**. Meta notes 24 GiB cards run 512K context; reaching 1M requires offloading the vision encoder to CPU ([Meta blog](https://research.meta.ai/blog/muse-glimmer-1-5)).

| Use case | Recommended quant | Resident weights | Measured decode | Accuracy |
| --- | --- | ---: | ---: | --- |
| 32GB main | INT4 QAT + DFlash2 | ~22.1 GiB (incl 1M KV) | 271.8 tok/s @128 (official) | 2.0% avg loss over 16 benchmarks |
| 32GB Blackwell | NVFP4 QAT + DFlash2 | ~21.8 GiB (incl 1M KV) | 258.6 tok/s @128 (official) | 1.3% avg loss |
| 24GB single | INT4 GGUF Q4_K | 15.7 GB weights | 512K context (official tier) | Q4_K is lossless repack of Meta QAT |
| 16GB entry | Unsloth UD-Q4_K_XL | 15.69 GB | 170 tok/s @RTX 5090 | 99.90% QAT weights exact |
| Multi-GPU 1M | Q4_K GGUF, global KV q4_1 | 19,964+17,258 MiB (2x3090) | 260 tool / 215 code tok/s | needle found @80K; quality suite passed |
| Lossless reference | BF16 | 59.6 GB + 5.5 GB drafter | -- (quality ref) | original weights |

Key: the bottleneck is **KV precision** and **DFlash-2 draft acceptance**, not download size. 13 global layers use q4_1 KV, cutting 1M from 13.0 GiB to 4.06 GiB; 39 sliding layers keep only a 2048 window.

### Hardware tier lookup

| VRAM / memory | Usable quant | Reference | Notes |
| --- | --- | --- | --- |
| 16GB+ | UD-Q4_K_XL / Q4_K | 170 (Unsloth 5090) / 15.7 GB weights | official recommends 17GB+ |
| 24GB | INT4 QAT (512K) | RTX 4090 / RX 7900 XTX / Arc Pro B60 | 1M needs vision CPU offload |
| 32GB | INT4 / NVFP4 + DFlash2 | RTX 5090 271.8 / 258.6 (official) | full 1M context |
| Unified 64GB | llama.cpp Q4_K / MLX 4-bit | M5 Pro 18.23 / 14.97 | full 1M KV uses 30.0 / 28.9 GB |
| Multi 2x24GB | vLLM INT4 TP2 / llama.cpp Q4_K | 553 code / 260 tool | 854 aggregate @C16, not mixed with single |
| Server | A100 / MI300X (official) | 218.8 / 160.0 @128 | H100 / PRO 6000 / B300 in official table |

## 2. Quantization fidelity: Unsloth UD v3.1 and official QAT

Protocol: Unsloth measured ~695K tokens / 10 task areas (Wikipedia, chat, code, math, Chinese/Japanese/French, multilingual web, multilingual chat, 32K long context), per-tier Top-1 agreement and KLD, referenced against **BF16 GGUF** ([Unsloth docs](https://unsloth.ai/docs/models/muse-glimmer)).

| Quant | Disk size | Avg Top-1 (higher better) | Avg KLD (lower better) |
| --- | ---: | ---: | ---: |
| UD-IQ2_XXS | 10.74 GB | 88.87% | 0.1085 |
| UD-IQ2_XS | 11.51 GB | 90.41% | 0.0835 |
| UD-IQ2_M | 12.25 GB | 91.03% | 0.0749 |
| UD-Q2_K_XL | 12.44 GB | 91.30% | 0.0711 |
| UD-IQ3_XXS | 13.12 GB | 92.35% | 0.0566 |
| UD-IQ3_M | 13.35 GB | 92.52% | 0.0545 |
| UD-Q3_K_XL | 14.12 GB | 93.35% | 0.0454 |
| UD-IQ4_XS | 15.68 GB | 94.86% | 0.0312 |
| UD-Q5_K_M | 19.19 GB | 96.96% | 0.0142 |
| UD-Q5_K_L | 19.77 GB | 97.14% | 0.0129 |
| UD-Q5_K_XL | 21.78 GB | 97.49% | 0.0105 |
| UD-Q6_K_XL | 26.25 GB | 98.33% | 0.0066 |
| Q8_0 | 29.61 GB | 98.60% | 0.0054 |

Conclusion: **UD-IQ4_XS (15.68 GB / 94.86%) is the 16GB sweet spot on the BF16 curve**; UD-Q5_K_M and above exceed 96% Top-1. **Important caveat**: UD-Q4_K_XL and NVFP4 are Meta QAT weights (a different model from BF16), which Unsloth explicitly keeps off the BF16 curve — compare them against their own exact QAT reference:

| QAT quant | Disk | Weights exact vs QAT checkpoint | mean KLD (llama.cpp) |
| --- | ---: | ---: | ---: |
| Unsloth UD-Q4_K_XL | 15.69 GB | 99.90% | 0.01330 |
| Meta's own INT4 Q4_K | 15.69 GB | 96.59% | 0.01348 |
| Naive re-quant Q4_K | 15.69 GB | 5.97% | 0.08135 |

Official: INT4 loses **2.0%** average accuracy over 16 benchmarks, NVFP4 **1.3%** ([Meta card](https://huggingface.co/meta-models/Muse-Glimmer-1.5-30B)).

### More quant charts

Per-tier fidelity in [Unsloth docs](https://unsloth.ai/docs/models/muse-glimmer); verbatim table in [`assets/community/unsloth/README.md`](assets/community/unsloth/README.md).

## 3. Speed: DFlash-2 and 1M KV

**DFlash-2 speculative decoding** (tonyd2wild, 2x RTX 3090, Q4_K QAT GGUF, draft acceptance by position 75%->8%, 3.8 tokens/step average, single-stream decode tok/s):

| Scenario | Decode tok/s | Draft acceptance |
| --- | ---: | --- |
| Tool call | 259-260 | 57-61% |
| Code | 215-231 | 45-51% |
| Reasoning (high) | 189 | 34-38% |
| Prose | 88 | 12-14% |

Acceptance drops with position (pos1 75% -> pos15 8%); **high-repetition tasks gain a lot, free-form writing hardly at all**. A second 2x3090 llama.cpp recipe reaches 320 tok/s code with 3-stream aggregate, but per-stream drops to 134 — aggregate is not single-stream speed.

**The key to 1M KV** (same recipe): 13 global layers (3, 7, ..., 51) use `q4_1` KV, 39 sliding layers use an f16 ring; 1M global KV drops from 13.0 GiB (f16) to **4.06 GiB**, sliding ring ~0.63 GiB. Launch with `-ctk q4_1 -ctv q4_1 --cache-type-k-swa f16 --cache-type-v-swa f16` ([llama.cpp PR #35154](https://github.com/ggml-org/llama.cpp/pull/35154)).

**M5 Pro three-build comparison** (pratikgx, 64GB unified memory, all full 1M KV, temp 0, reasoning low, 256 gen):

| Build | @512 | @128K | prefill @16K | TTFT @128K | 1M memory |
| --- | ---: | ---: | ---: | ---: | ---: |
| llama.cpp 4-bit Q4_K | **18.23** | 12.80 | 321.96 | 559.61 s | 30.029 GB |
| MLX 4-bit (QAD INT4) | 14.97 | 12.07 | 285.36 | 567.74 s | 28.851 GB |
| ⚠️ MLX 8-bit oQ8e | 9.83 | 8.61 | **398.12** | **393.49 s** | 43.651 GB |

All three score **50/50** on the Fixed Quality Suite v1 (math 20/20, code 10/10, IF 10/10, tool 5/5, 32K needle 5/5) — 8-bit brings no quality gain, only faster prefill and earlier first token.

### Find a route by your hardware (first-hand runs)

> Each row is one same-box same-config route. Numbers are not cross-row comparable, but you can match your hardware and reproduce; full conditions in [BENCHMARKS section 1](assets/BENCHMARKS.md).

| Your hardware | Engine | Quant / precision | Key params & method | Result | Best for |
| --- | --- | --- | --- | --- | --- |
| RTX 5090 32GB | muse-inference | INT4 QAT + DFlash2 | batch=1, 128 tok input | 271.8 tok/s (official) | fastest single GPU |
| RTX 5090 32GB | muse-inference | NVFP4 QAT + DFlash2 | batch=1 | 258.6 tok/s (official) | Blackwell |
| 2x RTX 3090 24GB | vLLM INT4 | fractional_q4 W4A8 + INT8 KV | TP2, DFlash2 15 drafts | 553 code / 854 aggregate | serving |
| 2x RTX 3090 24GB | llama.cpp | Q4_K GGUF + q4_1 KV | 1M unified KV pool, 8 slots | 260 tool / 215 code | GGUF route |
| M5 Pro 64GB | llama.cpp | Q4_K | 1M KV, temp 0 | 18.23 @512 | fastest Mac generation |
| M5 Pro 64GB | MLX | 8-bit oQ8e | 1M KV | 398 prefill @16K | long-doc first token |
| RTX 5090 | Unsloth | UD-Q4_K_XL | 15.69 GB | 170 tok/s | quant quality |

**Tuning rules**: 1) INT4/NVFP4 are QAT weights — never naively re-quantize from BF16 (6x worse KLD); 2) use q4_1 global + f16 sliding KV to fit 1M; 3) engine roles: **vLLM for serving, llama.cpp GGUF for general use, muse-inference as official reference, MLX for Mac**.

## 4. Quant format swap (mix & match)

Muse Glimmer 1.5 ships in 5 official formats ([GETTING_STARTED.md](https://huggingface.co/meta-models/Muse-Glimmer-1.5-30B/blob/main/GETTING_STARTED.md)): **BF16** (59.6 GB + 5.5 GB drafter), **GGUF INT4 Q4_K** (17.4 GB + 1.9 GB mmproj + drafter, recommended for llama.cpp), **NVFP4** (17.4 GB + 1.9 GB, SGLang/vLLM on Blackwell), **INT4 packed** (16.0 GB + 1.8 GB, engine authors / custom converters), **ExecuTorch** (muse-inference). Four DFlash-2 drafter precisions (INT4/NVFP4/Q8_0/BF16) accept 24.1–24.8% and can be mixed freely.

The vision encoder (~1.8B ViT-G/14) is a PTQ mixed-precision package (`Q4_1`/`Q8_0` in GGUF); on 24GB, offload vision to CPU for 1M — multiple 24GB cards fit it directly via q4_1 KV.

## 5. Other formats

- **Unsloth UD v3.1 GGUF**: 13-tier BF16 baseline curve + QAT exact-conversion analysis (UD-Q4_K_XL 99.90% exact), section 2.
- **MLX / oQ8e**: Mac route, 8-bit repack has fastest prefill but slowest generation (pratikgx three builds).
- **muse-inference**: Meta's official engine (PyTorch + ExecuTorch + Helion), `uv pip install muse-inference && muse-inference pull glimmer_1_5 && muse-inference serve`.

## 6. Other quant sources for 24GB

Besides official weights, these sources as of 2026-12-19, by reliability:

| Source | Tier | Size | Feasibility | Notes |
| --- | --- | --- | --- | --- |
| [Meta GGUF official](https://huggingface.co/meta-models/Muse-Glimmer-1.5-30B-GGUF) | INT4 Q4_K + mmproj + drafter | 17.4+1.9 GB | 24GB 512K / 32GB 1M | official llama.cpp route |
| [Unsloth UD](https://unsloth.ai/docs/models/muse-glimmer) | UD-IQ2_XXS -> Q8_0 + UD-Q4_K_XL | 10.74-29.61 GB | 12-32 GB tiers | per-tier fidelity; QAT exact conversion |
| [tonyd2wild vLLM](https://github.com/tonyd2wild/Muse-Glimmer-1.5-30B-vLLM-2x-RTX3090) | fractional INT4 glimmer_q4 | -- | 2x3090 | 553 tok/s code, 27/28 passed |
| [tonyd2wild llama.cpp](https://github.com/tonyd2wild/Muse-Glimmer-1.5-30B-2x-RTX3090) | Q4_K GGUF + q4_1 KV | 19.2 GB full set | 2x3090 1M | needle found @80K |
| [pratikgx dataset](https://huggingface.co/datasets/pratikgx/muse-glimmer-15-30b-m5-pro-mac-mini-bench) | Q4_K / MLX 4-bit / 8-bit | 15.7-33.4 GB | M5 Pro 64GB | three builds 50/50, raw data public |

Conclusion: fastest = RTX 5090 INT4 + DFlash2 (271.8 tok/s @128, official); serving = vLLM INT4 TP2 (553 single / 854 aggregate @C16); quant quality = Unsloth UD-Q4_K_XL (15.69 GB / 99.90% QAT exact / 170 tok/s). License: Apache-2.0, weights and engine commercially usable.

## 7. Launch example (llama.cpp)

Official GGUF + DFlash-2 drafter; llama.cpp needs b10355+ (muse-glimmer architecture) and PR #35153/#35154 (video + hybrid SWA KV):

```bash
# thinking mode (coding / agent recommended)
llama-server \
  -m Muse-Glimmer-1.5-30B-INT4-Q4_K.gguf \
  --mmproj mmproj-Muse-Glimmer-1.5-30B-INT4.gguf --image-max-tokens 4096 \
  --model-draft dflash-Muse-Glimmer-1.5-30B-INT4-Q4_K.gguf \
  --spec-type draft-dflash --spec-draft-n-max 15 -ngld 999 \
  -ngl 999 -fa on -c 65536 \
  --temp 1.0 --top-p 0.95 --top-k 64
```

```bash
# 1M context + 4-bit global KV (multi-GPU 24GB / large RAM)
llama-server \
  -m Muse-Glimmer-1.5-30B-INT4-Q4_K.gguf \
  --model-draft dflash-Muse-Glimmer-1.5-30B-INT4-Q4_K.gguf \
  --spec-type draft-dflash --spec-draft-n-max 15 \
  -ctk q4_1 -ctv q4_1 --cache-type-k-swa f16 --cache-type-v-swa f16 \
  -ngl 999 -fa on -c 1048576 --split-mode layer --temp 1.0 --top-p 0.95 --top-k 64
```

One-click scripts: [`run-24gb.sh`](assets/run-24gb.sh) / [`run-24gb.ps1`](assets/run-24gb.ps1), env vars override. Log new runs in [`benchmarks-README.md`](assets/benchmarks-README.md).

Pitfalls: add `q4_1-q4_1` to `-DGGML_CUDA_FA_QUANTS` for CUDA; video input needs `ffmpeg`/`ffprobe` on PATH. `reasoning_effort` accepts only `low/medium/high/xhigh` (case-sensitive, `"LOW"` returns 500), default xhigh; leave `max_tokens` budget for reasoning. Never naively re-quantize QAT weights to smaller groups — ~3% PPL regression. On a single 24GB card, 1M needs vision offload to CPU; only 512K fits fully on card.

## 8. FAQ

**Q: INT4 or NVFP4?** A: Blackwell (RTX 50 series) -> NVFP4 (native Tensor Cores, 1.3% avg loss); Apple / pre-Blackwell NVIDIA / AMD / Intel / CPU -> INT4 (INT8 acceleration, 2.0% loss). Weights + 1M KV are ~21.8 / 22.1 GiB respectively.

**Q: Why is DFlash-2 sometimes fast, sometimes useless?** A: Draft acceptance decides — code/tool 50-60% acceptance yields 215-260 tok/s, free prose only 12-14% (88 -> ~100). On M5 Pro random-word prompts only 10-21% accepted, but a real vision-check answer at 56/75 accepted hits 71.85 tok/s.

**Q: UD-Q4_K_XL and UD-IQ4_XS are both 4-bit — why separate?** A: UD-IQ4_XS is quantized from BF16 and referenced to the BF16 curve (94.86% Top-1); UD-Q4_K_XL is converted from Meta's QAT checkpoint and referenced to that checkpoint (99.90% weights exact) — two different models, Unsloth explicitly keeps them off one curve.

**Q: llama.cpp / MLX / 8-bit on M5 Pro?** A: generation speed -> llama.cpp Q4_K (18.23); long-doc first token -> MLX 8-bit (TTFT 393 s vs 568 s for 4-bit); all three score 50/50 quality.

**Q: Commercial use?** A: Apache-2.0; weights and muse-inference engine are commercially usable.

## 9. Changelog

- 2026-12-19: initial version. 65 runs / 5 engines, every run traced to Meta official blog/card/GETTING_STARTED, Unsloth docs, pratikgx first-hand dataset, and tonyd2wild's two GitHub recipes.
- 2026-12-19: structure aligned with sister repos `qwen4-35b-a3b-benchmarks` and `mistral-5-nano-nemochonk-95b-benchmarks` — 10-section README, 8 author charts (light/dark), 4 community archives, launch scripts, log template, bilingual handoff/project summary; panorama/hardware-map/speed/decision complete.
- 2026-12-19: panorama uses Unsloth UD 13-tier Top-1 curve + Meta official 5-model same-protocol index recomputation; QAT weights (INT4/NVFP4) marked with ⚠ diamonds, never mixed with the BF16 curve.

- 2026-12-20 (page optimisation): speed chart rebuilt as a full 71-run single-stream "device x quant model x engine" grouped bar chart (coloured by quant family, scenario + ⚠ annotated); first-chart watermark unified to the full repo name; homepage now shows the three images first (no long prose before them); all 75 detail rows merged into one small-font table (tier column grouped by VRAM, no horizontal scroll).

- 2026-12-21 (wave 6): Matrix 75->**83 runs** - eight first-hand community additions: PlayStation 5 mixed IQ pack (JSON/code 47.81-48.66), DGX Spark TensorFold official NVFP4 (C1 52.9, prefill 4,996), RX 7900 XT 20GB UD-Q3_K_XL (code_g 99.60), RTX 3060 12GB custom sm_86 kernel (code 202.71), M5 Pro Splash single-stream code 78.7, RTX 3090 chaOS bare-metal (wall 267), Blackhole P150A BFP4 (tg128 21.06), RTX 5090 jade (reasoning 257). Speed chart now 79 single-stream runs.

- 2026-12-22 (wave 7): Matrix 83->**88 runs** - five first-hand community additions: RTX 5090 vLLM SM120 FP8 attention (c=1 254.4, prefill 16,216; 84), R9700 radiance 2.11.0 (file edits 390; 85), L40S NVFP4 (prose 107.05, sparkDash 97.1%; 86), RTX 5090 mengine (tg256 917; 87, ⚠ ablated v2), RX 9070 XT EXL3 3.0bpw (code 128.2; 88). Speed chart now 84 single-stream runs.

- 2026-12-23 (wave 8): Matrix 88->**95 runs** - seven first-hand community additions: RTX 5060 Ti 16GB Betelgeuse (code 113 / reasoning 82 / prose 35; 89), RTX 5090 Laptop QALT (pooled 169.09, 100/100 natural stops; 90), DGX Spark SGLang (C1 49.7 / C8 300; 91), RTX 3090 YURI-1M (1M pure VRAM, greedy 136.3 / burst 419.8; 92), RTX 3090 Glimmer-3090 (32K 112.4; 93), R9700 HIP Recipe (code median 130.09; 94), RX 7900 XTX Citri (Python DFlash2 143.24; 95). Speed chart now 91 single-stream runs.

- 2026-12-24 (wave 9): Matrix 95->**105 runs** - ten first-hand community additions: CMP 170HX/A100 amperegen (252.33 mean / 632.26 peak; 96), Tesla V100 Strata (88; 97), TITAN RTX glimmer-turbo-sm75 (230.2; 98), 2x T4 1M (97.8 soaked; 99), 2x RTX 3090 silex (325 median; 100), RTX 5090 mengine 5-branch tree (424.4; 101), 2x RTX 4070 Ti vLLM (191.2 single agent; 102), RX 7900 XTX Citri (202 code; 103), M5 Max NukeTorch (177.3; 104), RX 9070 XT XVI (145-154 code; 105). Speed chart now 101 single-stream runs.

- 2026-12-25 (wave 10): Matrix 105->**116 runs** - eleven first-hand community additions: RTX 3060 muse-fast60 IQ2 38c (writing 51.28; 106), 2x RTX 2080 Ti SGLang Q8+DF2 (96; 107), Arc Pro B70 B-Line (162 @103-126K; 108), DGX Spark BARE (272.0 copy/edit; 109), Olares One Strata GSQ-RCO IQ3_XXS (113-117 short; 110), 4060Ti+5060Ti vLLM (60.3 chat; 111), Radeon VII + MI50 Scream HIP (121.6; 112), RTX 4090 glimmer (56.76 raw T=1; 113), M5 Pro muse-inference (41.9; 114), RTX 3090 Strata agentic (227-320; 115), RTX 5090 phylotic (355.4; 116). Speed chart now 112 single-stream runs.

- 2026-12-26 (wave 11): Matrix 116->**124 runs** - eight first-hand community additions: RX 9070 XT tj-rdna4-hip (code/edit 237-384; 117), RTX 5070 Ti OROCHI pure Vulkan (60.9; 118), M5 Max NukeTorch 2.0 (188.0; 119), M5 Max Blood (50.6, 128/128 bit-exact; 120), RTX 4060 Ti DFlash-2 vs SoloSpec (62.34; 121), 2x Arc B580 xe-serve (51.6-69.4; 122), RX 6800 NoTensorStrata (59.2; 123), RTX 3090 QEngine (160 text / 288 code; 124). Speed chart now 120 single-stream runs; added "quantization quality at comparable size" chart (assets/unified/quality/).

- 2026-12-26 (five-pack showdown): added a top "Five Hugging Face quant packs" comparison (official NVFP4 / STQ 3.50 / STQ 3.00 / Coder393 NVFP4 / Coder393 STQ 3.00: scores x quality x speed x local pick). Verdict: best overall `STQ-3.50bpw-Attn4.00`, 16GB single GPU `STQ-3.00bpw-Attn3.50`, best coding Coder393 `STQ-3.00bpw-Attn3.50`.\n\n## 10. Sources

- 2026-12-27 (wave 12): Matrix 124->**142 runs** - eighteen first-hand community additions: M4 Pro strata-metal (36.5 UD-IQ3_M / 43.1 GSQ-RCO; 125-126), RTX 5070 Ti muse-glimmer-cuda EXL3 HQ-4.00 + SoloSpec (106.6; 127), RTX PRO 6000 EXL3-SC-QAD 1.93bpw (248.24; 128) and SC-ToolCal 1.88bpw (222.2; 129), RTX 5090 BFuzed16 / 8.19 / 4.46 (65 / 115 / 181; 130-132), RTX 3090 glimmer-turbo-win Q5 uncensored (138; 133, ⚠) and glimmer-forge (261.2; 134), 2x RTX 2080 Ti LaJiLao (46.5; 135), EVO-X2 Strix Halo (21.8; 136), Radeon 8065S DFlash prototype (62.1; 137), RX 7900 XTX Windows citri (180; 138), L4 DFlash-2 (40.5; 139), MI50 gfx906 (29.3; 140), DRIVE Thor pico-thor NVFP4 (165.2; 141) and Coder393 (95.52; 142, ⚠). Speed chart now 138 single-stream runs; quality chart adds same-protocol BFuzed tiers (BFuzed8.19: KLD 0.000101 / Top-1 99.70%) and Yash456k EXL3-SC 1.93bpw (PPL 8.15 / Top-1 77.50%).
- 2026-12-28 (wave 13): Matrix 142->**150 runs** - eight first-hand community additions: ouroborosofficial STQ 3.50 16GB recipe (RTX 5080 weighted 427.6, UGU_BF16 KLD 0.036081), RTX 2080 Ti HDLab Lightning FITQ t2 61.7, Tenstorrent Blackhole P150a tt-muse 28.1, H365+880M iGPU Vulkan 25.65, 2x Vega 20 VegaPulse TP2 56.58, RTX 3090 baku2 177.0, RTX 5080 PyRin v5 @128K 213.5, M1 Pro pewter 14.09. Speed chart now 146 runs; quality chart adds same-protocol F (STQ 3.50 UGU_BF16 0.036081).
- 2026-12-29 (wave 14): Matrix 150->**158 runs** - eight first-hand community additions: RTX 5090 Outshine 580 coding turns (official NVFP4 + int8 KV), RTX 4090 Basalt-Ada DSpine LoRA 240.7, 2x RTX 3080 20GB vLLM TP2 145, RTX 2000 Ada MuseCore 68.3, DGX Spark REXL3 co-resident 58.1, CMP 90HX 10GB Strata 43.6, RTX A5000 muse-rs 40 @321K, GB10/5090 QAT DFlash2 33.02.
- Sister benchmark repos: [qwen4-35b-a3b-benchmarks](https://github.com/lifeidle/qwen4-35b-a3b-benchmarks) · [mistral-5-nano-nemochonk-95b-benchmarks](https://github.com/lifeidle/mistral-5-nano-nemochonk-95b-benchmarks) · [llm-quant-benchmarks](https://github.com/lifeidle/llm-quant-benchmarks) · [qwen4-27b-flash-air-forecast](https://github.com/lifeidle/qwen4-27b-flash-air-forecast)

- Project docs: [Project summary](assets/PROJECT_SUMMARY.en.md) · [AI handoff](assets/HANDOFF.en.md)
- [Meta official model card](https://huggingface.co/meta-models/Muse-Glimmer-1.5-30B) (architecture, benchmark table, AA index, quant schemes, artifacts)
- [Meta official blog](https://research.meta.ai/blog/muse-glimmer-1-5) (5 devices x 6 lengths prefill/decode table, quant comparison, hardware tiers)
- [GETTING_STARTED.md](https://huggingface.co/meta-models/Muse-Glimmer-1.5-30B/blob/main/GETTING_STARTED.md) (8 repos, engine commands, sampling params)
- [Unsloth docs](https://unsloth.ai/docs/models/muse-glimmer) (UD v3.1 13-tier Top-1/KLD, INT4 QAT analysis, drafter precisions)
- [pratikgx first-hand dataset](https://huggingface.co/datasets/pratikgx/muse-glimmer-15-30b-m5-pro-mac-mini-bench) (M5 Pro three-build raw data)
- [tonyd2wild vLLM recipe](https://github.com/tonyd2wild/Muse-Glimmer-1.5-30B-vLLM-2x-RTX3090) · [llama.cpp recipe](https://github.com/tonyd2wild/Muse-Glimmer-1.5-30B-2x-RTX3090)
- Community archives with verbatim tables and caveats: `assets/community/github-2026-12-29/` · `assets/community/github-2026-12-28/` · `assets/community/meta-official/` · `assets/community/unsloth/` · `assets/community/pratikgx-apple/` · `assets/community/tonyd2wild-3090/` · `assets/community/github-2026-12-19/` · `assets/community/github-2026-12-19b/` · `assets/community/github-2026-12-20b/` · `assets/community/github-2026-12-20c/`

- 2026-12-19: first image switched to the shared "unified local-quant baseline" (X=GGUF size, Y=AA score normalized x per-tier Top-1 estimated score, six models on one ruler); added 19 GitHub community first-hand runs (RTX 4090/3090/5090M/V100, DGX Spark single/dual, M2 Pro/M1 mini/M5 Ultra, RDNA3/Strix Halo), matrix 13->32 runs.
- 2026-12-19 (late): second sweep added 18 first-hand runs (Intel Arc + Ascend NPU first-time coverage); unified first image synced; top section streamlined. Matrix 32->50 runs.
- 2026-12-20: third `pushed:>=12-19` sweep added 15 first-hand runs - **first-time Google TPU v6e-1 coverage**, plus Intel Arc B70 SYCL, CMP 170HX, AMD 8060S/Strix Halo, Windows glimmer-turbo, Mac oMLX/Pulsar, DGX Spark multi-session, 2x3090 NVFP4; repo About (description/topics/homepage) fully rewritten for Muse Glimmer 1.5 with search keywords. Matrix 50->65 runs.
- 2026-12-19 (late): second multi-keyword sweep of GitHub repos/issues/PRs + Hugging Face, adding 18 first-hand runs — **first-time coverage of Intel Arc (B65/B70) and Ascend 950 NPU platforms**, plus RTX PRO 6000/5000, RTX 5090 NVFP4 at full 1M, single V100 16GB full-VRAM, 2x/4x 3090 Full BF16, M5 Ultra Helion; first image synced to sister repos' latest method (geometric mean of 6 AA sub-scores); top section streamlined into a "one image, one caption" three-step selection flow, dropping the redundant selection panorama. Matrix 32->65 runs.
- 2026-12-20: Added interactive first chart `assets/unified/local-quant/interactive.html` (one shared engine, per-repo embedded data) - view 1 six-model comparison, click this repo's model to reach view 2 per-tier per-provider fidelity with provider/bit/size/fidelity filters and a sortable pick table; cross-provider compares relative-to-full retention only. Homepage first-chart prose trimmed again; static image kept as offline fallback.

- 2026-12-20 (wave 4): added 6 first-hand runs (66–71) — RTX PRO 6000 Blackwell 96GB SGLang Wave 11 NVFP4 KV (422.9 low / 342.7 high, 13,788 prefill @64K), Apple M5 Max Splax (146.8–161.3 coding, 184.1 structured), DGX Spark SAGE-REXL3 4.38bpw (160.23 tok/s), Apple M2 Pro 32GB MLX NVFP4 + DFlash-2 (10.42→12.70), Tenstorrent Blackhole p150a TTNN (40.21 code / 57.97 @16K), Apple M4 Max oQ5e (19.74 gen tps). Matrix 65→71 runs; engines 5→8 (Splax / REXL3 / TTNN), quant families 7→11, new platform Tenstorrent.

- 2026-12-20 (wave 5): added 4 more community first-hand runs (72–75) — RTX 3090 llama.cpp b13413 UD-IQ4_XS + DFlash-2 (short_code 576 low / 667 off; 6,814 prefill @98K), RTX PRO 6000 Max-Q 96GB TensorFold NVFP4 W4A4 + DFlash-2 (median 75.73→145.86, 1.93×; ⚠ custom pack), M5 Max 128GB Metal 4 GGUF server (prefill 660–960; 38–156 code with drafter), 2×RX 7900 XTX INT4 TP2 fork (C++ 130.37 / Korean prose 39.30→46.95; 128K 57.91/124.92). Matrix 71→75; engines 8→10 (TensorFold / Metal 4); quant families 11→12.

> Data checked 2026-12-20. Engines and quants move fast; refer to linked sources. ⚠️ Peaks (short prompt + speculative decoding) are not sustained decode; aggregate throughput (multi-concurrency) is never mixed with single-stream; fidelity references differ by provider (BF16 vs QAT checkpoint) and are never cross-compared.