# Muse Glimmer 1.5 30B 实测矩阵：量化 × 硬件 × 引擎

![License: Apache-2.0](https://img.shields.io/badge/License-Apache--2.0-blue?style=flat-square) ![Stars](https://img.shields.io/github/stars/lifeidle/muse-glimmer-1.5-30b-benchmarks?style=flat-square) ![Last commit](https://img.shields.io/github/last-commit/lifeidle/muse-glimmer-1.5-30b-benchmarks?style=flat-square) ![199 data rows](https://img.shields.io/badge/167-data%20rows-blue?style=flat-square) ![80 engines](https://img.shields.io/badge/64-engines-purple?style=flat-square) ![10 charts](https://img.shields.io/badge/10-charts-orange?style=flat-square) ![12 quant families](https://img.shields.io/badge/12-quant%20families-green?style=flat-square)

[English](README.md) · 简体中文

## 三图速览：选模型 → 定引擎和量化 → 看实测速度

### ① 选模型：量化后还能跑多少分（三仓统一首图）

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/unified/local-quant/unified-quant-dark.png">
  <source media="(prefers-color-scheme: light)" srcset="assets/unified/local-quant/unified-quant-light.png">
  <img src="assets/unified/local-quant/unified-quant-light.png" alt="量化后推测跑分：GGUF 体积 × 满血分 × 逐档保真度">
</picture>

### ② 定引擎和量化档：按显存对号入座

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/decision/hardware-map-dark.png">
  <source media="(prefers-color-scheme: light)" srcset="assets/decision/hardware-map.png">
  <img src="assets/decision/hardware-map.png" alt="硬件速查地图：显存档位 × 引擎族 × 速度区间">
</picture>

### ③ 看实测速度：设备 × 量化模型 × 引擎

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/decision/speed-by-hardware-dark.png">
  <source media="(prefers-color-scheme: light)" srcset="assets/decision/speed-by-hardware.png">
  <img src="assets/decision/speed-by-hardware.png" alt="全量实测解码速度：设备 × 量化模型 × 引擎（195 条单流）">
</picture>

### ④ Hugging Face 五个量化包对决：跑分 × 质量 × 本地最佳选择

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/unified/quality/hf-five-pack-compare-dark.png">
  <source media="(prefers-color-scheme: light)" srcset="assets/unified/quality/hf-five-pack-compare.png">
  <img src="assets/unified/quality/hf-five-pack-compare.png" alt="五个 Muse 1.5 量化包：官方 NVFP4、STQ 3.50、STQ 3.00、Coder393 NVFP4 与 STQ 3.00 的成绩与质量对比">
</picture>

> **本地综合最佳：`STQ-3.50bpw-Attn4.00`**（比更大的官方 NVFP4 KLD 低 28.2%、Top-1 +1.17 pp、PPL 1.0386 vs 1.0707，文本少 2.66 GiB）；16GB 单卡选 `STQ-3.00bpw-Attn3.50`；最强编码 / Agent 选 Coder393 `STQ-3.00bpw-Attn3.50`（727/798、LCB 95）。来源与口径见 [hf-five-pack-data.json](assets/unified/quality/hf-five-pack-data.json)。


### ⑤ 同体积量化质量对比：保真度实测（KLD ↓ / Top-1 ↑）

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/unified/quality/quality-compare-dark.png">
  <source media="(prefers-color-scheme: light)" srcset="assets/unified/quality/quality-compare.png">
  <img src="assets/unified/quality/quality-compare.png" alt="同体积量化质量对比：Mean KLD、Top-1 与 PPL 漂移">
</picture>

> 同协议分组内可直接横比，⚠ 跨协议组仅作方向参考；逐条数值与来源见 [quality/data.json](assets/unified/quality/data.json)。



> 199 条实测（社区/一手 192、官方/机构 7），每条带三层标签 L1 硬件/显存 × L2 量化 × L3 引擎；⚠ = 衍生权重 / 内核对照，聚合吞吐不进单流；图① 为方向性估算，口径见 [data.json](assets/unified/local-quant/data.json)。交互：[量化选型](assets/unified/local-quant/interactive.html) · [硬件速查](assets/hardware-guide.html) · [离线矩阵](assets/matrix3d.html) · [在线 4D 矩阵](https://models.specul.com/benchmark/matrix4d.html) · 逐条数据：[BENCHMARKS](assets/BENCHMARKS.md)

**关键词 / Keywords:** Muse Glimmer 1.5 benchmark, Muse-Glimmer-1.5-30B, Meta 30B local model, DFlash-2, INT4 QAT, NVFP4, GGUF, Unsloth UD v3.1, llama.cpp, vLLM, MLX, muse-inference, RTX 5090, 2x RTX 3090, M5 Pro, 1M context, 量化 速度 对比.

> 本仓记录 Muse Glimmer 1.5 的「量化 × 硬件 × 引擎」公开实测，方法与姊妹仓 `lifeidle/qwen4-35b-a3b-benchmarks`、`lifeidle/mistral-5-nano-nemochonk-95b-benchmarks` 一致，仅主模型不同。每条数据都有来源，完整逐条数据见 [BENCHMARKS.md](assets/BENCHMARKS.md)。

**先看这张：按档位选路线**

| 档位 | 首选路线 | 代表解码速度（单流） | 关键限制 |
| --- | --- | --- | --- |
| **16GB** | RTX 5060/5070 Ti 16GB NVFP4 / V100 16GB VTQ | 54.9（5060Ti）/ 227 structured（5070Ti）/ 331 DFlash（V100） | 权重 15.7GB 起；1M KV 需卸载或 INT8 |
| **24GB** | RTX 4090/3090 llama.cpp Q4_K + DFlash2 | 190–222（4090）/ 307 HumanEval（3090） | 权重+1M KV ≈22.1 GiB；1M 需 vision 卸载 CPU |
| **32GB** | RTX 5090 NVFP4 满 1M（vLLM）/ INT4（官方） | **341–376 reasoning**（NVFP4 满1M）/ 271.8 @128（INT4 官方） | NVFP4 仅 Blackwell 原生；满 1M 权重+KV 需 32GB |
| **48GB+** | RTX PRO 6000 / 2×3090 / Strix Halo | 171.9（PRO6000）/ 345（2×3090 code）/ 155（Strix Halo lists） | 多卡为 TP2/层切，聚合吞吐不混排 |
| **统一内存（Mac）** | M5 Ultra Helion / M5 Max muse-inference / M5 Pro llama.cpp | 67.2 @32K（M5 Ultra）/ 55.6（M5 Max 官方）/ 18.23（M5 Pro） | M5 Pro 满 1M KV 占 30 GB RSS |
| **新平台** | Intel Arc B70 / 昇腾 950 NPU / Google TPU v6e-1 | 98 DFlash（Arc B70）/ 258.8 MXFP8+DFlash（NPU）/ 64.7（TPU） | 均为社区一手；内核/引擎各不同，方向参考 |
| **服务器参考** | A100 / MI300X（官方） | 218.8 / 160.0 tok/s @128 | MI300X 为 AMD 桌面代理；AA 指数 34 |

**完整明细（全部 199 条 · 一张表按档位归类 · 档内按代表速度降序）**

> 档位顺序：16GB → 24GB → 32GB → 48GB+ → 统一内存 → 服务器 → 多卡；⚠ = 衍生权重 / 内核对照，聚合吞吐已注明、不进单流；来源列 #编号 对应 [BENCHMARKS](assets/BENCHMARKS.md) 的完整配置（含上下文 / Prefill / 显存）。

| <sub>档位</sub> | <sub>硬件</sub> | <sub>引擎</sub> | <sub>量化</sub> | <sub>解码 tok/s</sub> | <sub>质量 / 条件</sub> | <sub>来源</sub> |
|---|---|---|---|---|---|---|
| <sub>16GB</sub> | <sub>NVIDIA RTX 5080 16GB（​Blackwell sm_​120，​360W…</sub> | <sub>basalt fork（​museglimmer-​stq-​16gb…</sub> | <sub>STQ-​Trellis 3.50bpw +​ Attn 4.00bpw…</sub> | <sub>427.6 tok/​s 加权解码（​72K 纯 VRAM；​152K 429.6，​262K 421.8，​UGU_​BF16 420.1）</sub> | <sub>BF16 KLD 0.036354 /​ Top-​1 94.26% /​ PPL×1.041483…</sub> | <sub><a href="https://github.com/ouroborosofficial/muse-glimmer-30b-16gb-recipe">#143 ouroborosoffi…</a></sub> |
| <sub>16GB</sub> | <sub>AMD Radeon RX 9070 XT 16GB…</sub> | <sub>tj-​rdna4-​hip（​C+​+​20 原生 HIP +​ DFlash2）</sub> | <sub>ISTA GSQ-​RCO IQ3_​XXS…</sub> | <sub>code/​edit 237–​384（​DFlash-​2，​lossless exact）​；​raw decode 40.9</sub> | <sub>零 PCIe spill；​12.84 GiB VRAM @80K；​verify16 28.8 ms（​30.4 ms @16K）</sub> | <sub><a href="https://github.com/Thejuampi/tj-rdna4-hip">#117 Thejuampi</a></sub> |
| <sub>16GB</sub> | <sub>NVIDIA RTX 5080 16GB（​Blackwell sm_​120a…</sub> | <sub>muse-​strata-​vram16gb-​blackwell…</sub> | <sub>PyRin custom v5（​10.220 GiB…</sub> | <sub>213.5 tok/​s @128K（​峰 299.5；​256K 145.0，​512K 102.0，​1M 46.3；​代码编辑 594.5）</sub> | <sub>128K 与 256K 5/​5 任务全对；​512K 4/​5；​1M NIAH 3/​3…</sub> | <sub><a href="https://github.com/PyRin-c/muse-strata-vram16gb-blackwell">#149 PyRin-​c</a></sub> |
| <sub>16GB</sub> | <sub>AMD Radeon RX 9070 XT 16GB…</sub> | <sub>Radiance Wave 3 (rdna4-​lab)</sub> | <sub>Coder393 Radiance Wave 3</sub> | <sub>162.4 tok/​s Low（​256.5 Direct，​Stock 136.9/​202.8）</sub> | <sub>同测 KLD 0.03832</sub> | <sub><a href="https://github.com/parth-thakre/rdna4-lab">#170 parth-​thakre…</a></sub> |
| <sub>16GB</sub> | <sub>AMD Radeon RX 9070 XT 16GB（​Windows 11，​XVI）</sub> | <sub>XVI（​C11 +​ gfx1201 HIP 内核，​Windows 原生）</sub> | <sub>INT4 +​ DFlash（​256K Q8 KV +​ vision）</sub> | <sub>code 145–​154（​DFlash）​/​ prose 77–​87（​DFlash）</sub> | <sub>Ryzen 7 5700G +​ 32 GB RAM；​无 Python/​框架；​默认参数</sub> | <sub><a href="https://github.com/tomatoespotatoes/xvi">#105 tomatoespotat…</a></sub> |
| <sub>16GB</sub> | <sub>NVIDIA RTX 5060 Ti 16GB（​PCIe 3.0 x8，​180W）</sub> | <sub>Betelgeuse Glimmer（​MT12 +​ DFlash-​2 +​ B…</sub> | <sub>GSQ-​RCO IQ3_​XXS（​量化权重）​+​ DFlash-​2</sub> | <sub>code 113 /​ reasoning 82 /​ prose 35</sub> | <sub>Meta DeepSWE v1.1 xhigh 74.1%；​16GB 单卡 +​ 16GB DDR4；​WSL2 +​ Docker</sub> | <sub><a href="https://github.com/L4TN/muse-glimmer-5060ti">#89 L4TN</a></sub> |
| <sub>16GB</sub> | <sub>NVIDIA RTX 5070 Ti 16GB…</sub> | <sub>muse-​glimmer-​cuda（​C+​+​20/​CUDA 20…</sub> | <sub>EXL3 HQ-​4.00bpw（​12.68GiB）​+​ SoloSpec…</sub> | <sub>106.6 avg（​8-​prompt 面板，​JSON 159.8）​/​ short code 104.1–​108.8…</sub> | <sub>HQ-​4.00bpw 同协议 qbench KLD 0.0152 /​ Top-​1 95.4%（​官方 NVFP4 0.0321）​…</sub> | <sub><a href="https://github.com/BloedeBleidd/muse-glimmer-cuda">#127 BloedeBleidd</a></sub> |
| <sub>16GB</sub> | <sub>AMD Radeon RX 9070 XT 16GB（​gfx1201，​ROCm/​HIP）</sub> | <sub>glimmer-​exl3-​rdna4（​RDNA4 EXL3 WMMA 核）</sub> | <sub>EXL3 SC-​3.0bpw +​ 4-​bit KV…</sub> | <sub>105 tok/​s–​118 代码（​100–​102 散文；​409–​437 重写；​SC-​3.5bpw 105 /​ 366–​398 重写）</sub> | <sub>KL 0.0194（​SC-​3.0）​/​ 0.0098（​SC-​3.5）​vs GGUF IQ3_​XS ~0.07+​…</sub> | <sub><a href="https://github.com/verusferro/glimmer-exl3-rdna4">#162 verusferro</a></sub> |
| <sub>16GB</sub> | <sub>AMD Radeon RX 9070 XT 16GB…</sub> | <sub>ExLlamaV3 (rdna4-​lab)</sub> | <sub>EXL3 3.5bpw</sub> | <sub>101.0 tok/​s Low（​128.0 Direct，​3 编码题中位）</sub> | <sub>同测 KLD 0.0187</sub> | <sub><a href="https://github.com/parth-thakre/rdna4-lab">#169 parth-​thakre…</a></sub> |
| <sub>16GB</sub> | <sub>AMD Radeon RX 9070 XT 16GB…</sub> | <sub>ExLlamaV3 (rdna4-​lab)</sub> | <sub>EXL3 3.0bpw</sub> | <sub>95.6 tok/​s Low（​112.5 Direct，​3 编码题中位）</sub> | <sub>同测 KLD 0.0331</sub> | <sub><a href="https://github.com/parth-thakre/rdna4-lab">#168 parth-​thakre…</a></sub> |
| <sub>16GB</sub> | <sub>NVIDIA Tesla V100-​SXM2 16GB（​sm_​70，​Windows）</sub> | <sub>Strata（​V100 补丁构建）</sub> | <sub>3-​bit GGUF +​ DFlash-​2</sub> | <sub>code 88（​官方 Strata 12）​；​无草稿 36</sub> | <sub>Xeon E5-​2660 v4 +​ 64 GB RAM +​ CUDA 12.9；​V100 专用引擎补丁</sub> | <sub><a href="https://github.com/Abdelhayali/strata-v100">#97 Abdelhayali</a></sub> |
| <sub>16GB</sub> | <sub>AMD Radeon 8060S gfx1151（​ROG Flow Z13，​93W）</sub> | <sub>gufo +​ W4A4 prefill patches…</sub> | <sub>W4A4 /​ Q4_​K</sub> | <sub>code 77.8 /​ math 72.9（​W4A4）​；​128K 多轮 67.5 vs 12.6</sub> | <sub>11/​11 SHA-​256 精确 vs 无 drafter；​9/​9 tool calls；​math_​nll 0.0998</sub> | <sub><a href="https://github.com/olishoc/Muse-Glimmer-1.5-8060s-Optimisation">#55 olishoc</a></sub> |
| <sub>16GB</sub> | <sub>NVIDIA RTX 2000 Ada 16GB（​sm_​89，​Windows 11）</sub> | <sub>MuseEngine /​ MuseCore…</sub> | <sub>Muse-​Glimmer-​1.5-​30B-​FQ4-​G256…</sub> | <sub>68.3 tok/​s DFlash-​mix（​6.86/​rd；​base M=​1 12.0 @32K…</sub> | <sub>48/​48 精确匹配、​32/​32 快照缓存、​3/​3 NIAH；​单文件 12.2 MiB 无 llama.cpp/​ggml 依赖</sub> | <sub><a href="https://github.com/VJ-2303/MuseEngine">#152 VJ-​2303</a></sub> |
| <sub>16GB</sub> | <sub>NVIDIA RTX 5070 Ti 16GB +​ 32 GB DDR4 RAM…</sub> | <sub>KVMem +​ NInfer-​all（​全局注意力 KV 主机存储）</sub> | <sub>Muse Glimmer 1.5 30B…</sub> | <sub>64.1 tok/​s 首轮 /​ 76.0 后续（​1M 上下文）​；​130,938 tok 单请求 88.4</sub> | <sub>4,184 干扰项中 3 个目标 ID 全部召回（​142K/​615K/​807K）</sub> | <sub><a href="https://github.com/Miya451/kvmem-muse-glimmer-1.5">#164 Miya451</a></sub> |
| <sub>16GB</sub> | <sub>RTX 5070 Ti 16GB（​sm_​120，​300W）</sub> | <sub>Basalt +​ Logit-​Lens steering</sub> | <sub>NVFP4 QAT（​官方 ckpt）</sub> | <sub>63 conv /​ 227 structured（​接受 97.1%）​/​ 45 prose</sub> | <sub>0% 4-​bit requantization drift；​rank-​1 方向审计</sub> | <sub><a href="https://github.com/HemangKumawat/glimmer-lens">#43 HemangKumawat</a></sub> |
| <sub>16GB</sub> | <sub>NVIDIA RTX 5070 Ti 16GB（​纯 Vulkan 1.2，​无 CUDA）</sub> | <sub>OROCHI（​纯 C+​+​17 +​ Vulkan 1.2…</sub> | <sub>官方 INT4-​Q4_​K（​3.125-​bit DP4A…</sub> | <sub>60.9（​4.7K 真实代码，​无投机解码）</sub> | <sub>52/​52 层 100% GPU，​0 CPU tail，​0 2-​bit 权重，​0 VUID 错误…</sub> | <sub><a href="https://github.com/1picassoai/orochi">#118 1picassoai</a></sub> |
| <sub>16GB</sub> | <sub>AMD Radeon RX 6800 16GB（​NoTensorStrata）</sub> | <sub>NoTensorStrata（​无张量核心 Strata 分支）</sub> | <sub>FQ4-​hybrid +​ DFlash2 +​ BF16 MMVF</sub> | <sub>59.2 @1.4K /​ 22.2 @15.2K；​IQ2_​XXS 备选 23.6 @15K（​10.93 GiB）</sub> | <sub>Ryzen 7 5800X3D +​ 64 GB DDR4；​64/​64 stdio parity ·​ 精确贪婪 BF16 MMVF par…</sub> | <sub><a href="https://github.com/fgroo/NoTensorStrata">#123 fgroo</a></sub> |
| <sub>16GB</sub> | <sub>RTX 5060 Ti 16GB（​1×，​50/​52 层在卡）</sub> | <sub>TheInfamousJrod tuned…</sub> | <sub>NVFP4 /​ INT4 QAT</sub> | <sub>54.9 R1 /​ 44.3 C1（​50 层）​；​全 52 层 32.3</sub> | <sub>88.5 W；​62.0 tok/​s/​100W</sub> | <sub><a href="https://github.com/TheInfamousJrod/muse-glimmer-1.5-30b-sm86-sm120-tuning">#42 TheInfamousJr…</a></sub> |
| <sub>16GB</sub> | <sub>AMD Radeon RX 9070 XT 16GB…</sub> | <sub>Strata-​odce8 v2 T-​037</sub> | <sub>OctaQuanta e8p12 7.96 GiB</sub> | <sub>54.2 tok/​s std（​rep 83.6；​plain 37.3；​llama.cpp tg128 42.4）</sub> | <sub>WikiText-​2 60×512 PPL 8.0740 ·​ KLD 0.271 /​ Top-​1 80.2%</sub> | <sub><a href="https://github.com/mhndayesh/OctaQuanta">#187 mhndayesh/​Oct…</a></sub> |
| <sub>16GB</sub> | <sub>AMD Radeon RX 9070 XT 16GB…</sub> | <sub>Strata-​odce8 v2 T-​037</sub> | <sub>OctaQuanta S4_​K e4l4 13.78 GiB</sub> | <sub>44.7 tok/​s std（​rep 73.1；​plain 30.8；​llama.cpp tg128 37.0）</sub> | <sub>WikiText-​2 PPL 6.7764（​优于 Meta 官方 INT4 6.8444）​·​ KLD 0.027…</sub> | <sub><a href="https://github.com/mhndayesh/OctaQuanta">#188 mhndayesh/​Oct…</a></sub> |
| <sub>16GB</sub> | <sub>Tesla V100-​SXM2 16GB（​1×，​sm_​70）</sub> | <sub>VoltaXceed-​Dense v0.1.0（​原生 CUDA）</sub> | <sub>VTQ_​T4 4.125bpw /​ FITQ-​128 3.73bpw</sub> | <sub>纯 AR 34.79–​38.01；​DFlash structured 331.11 /​ code 233.86 /​ prose 113.17</sub> | <sub>100% 显存内、​0% offload；​≤58°C 主动冷却 best-​of-​3；​韩/​英双语测</sub> | <sub><a href="https://github.com/wjsghk7664/VoltaXceed-Dense">#39 wjsghk7664 Vo…</a></sub> |
| <sub>16GB</sub> | <sub>AMD Radeon RX 6800 XT 16GB…</sub> | <sub>BLACKADDER v2.8 Vulkan 1.2</sub> | <sub>OBLITERATED-​Q8 (52/​52 L)</sub> | <sub>29.56 tok/​s（​29.68；​selective 61.47 2.09×；​⚠ 去审查衍生）</sub> | <sub>⚠ P4 32/​32 exact；​0 VUID /​ 0 spills</sub> | <sub><a href="https://github.com/darkfibr/blackadder">#196 darkfibr/​blac…</a></sub> |
| <sub>16GB</sub> | <sub>PlayStation 5（​PS5，​AMD Oberon +​ 16GB GDDR6）</sub> | <sub>PS5-​Vulkan-​Inference 自研 gfx1013 运行时…</sub> | <sub>自混 imatrix 量化：​IQ4_​XS(Global)​+​IQ3_​XXS…</sub> | <sub>日语 28.65/​27.19；​英语 23.61–​31.30；​推理 25.61；​JSON/​代码 47.81–​48.66…</sub> | <sub>⚠ 结构化/​代码投机接受 96.96%（​255/​263）​；​8 系数值验证…</sub> | <sub><a href="https://github.com/akiba-tokyo-jp/PS5-MuseGlimmer-1.5">#76 akiba-​tokyo-​j…</a></sub> |
| <sub>16GB</sub> | <sub>AMD Radeon RX 6800 XT 16GB…</sub> | <sub>BLACKADDER v2.8 Vulkan 1.2</sub> | <sub>官方 INT4-​Q4_​K +​ 1M KV-​Vault</sub> | <sub>25.57 tok/​s（​1M KV-​Vault needle exact）</sub> | <sub>1M  needle 精确召回</sub> | <sub><a href="https://github.com/darkfibr/blackadder">#197 darkfibr/​blac…</a></sub> |
| <sub>16GB</sub> | <sub>AMD Radeon RX 9060 XT 16GB…</sub> | <sub>AMPERE</sub> | <sub>UD-​Q4_​K_​XL +​ DFlash2</sub> | <sub>15.1 t/​s with DFlash2 n_​max 4（​10.2 t/​s 无草稿；​2026-​12-​19）</sub> | <sub>—</sub> | <sub><a href="https://github.com/ominousrat/AMPERE">#198 ominousrat/​AM…</a></sub> |
| <sub>16GB</sub> | <sub>AMD RX 9070 XT 16GB（​RDNA4，​gfx1201…</sub> | <sub>ExLlamaV3 +​ RDNA4 Wave32 /​ Zen5 补丁</sub> | <sub>EXL3 3.0 bpw /​ 3.5 bpw +​ DFlash2 +​ 自…</sub> | <sub>3.0bpw code 128.2（​2 流 207.5）​；​3.5bpw code 126.8（​2 流 197.9）</sub> | <sub>视觉与工具调用开启；​16 GB RAM 可跑；​较 stock ExLlamaV3 解码最高 4.82×</sub> | <sub><a href="https://github.com/parth-thakre/exl3-rdna4-recipes">#88 parth-​thakre</a></sub> |
| <sub>16GB</sub> | <sub>NVIDIA RTX 4060 Ti 16GB…</sub> | <sub>llama.cpp PR 35316（​DFlash-​2 vs SoloSpe…</sub> | <sub>ISTA GSQ-​RCO IQ3_​XXS +​ DFlash2 Q4_​K…</sub> | <sub>DFlash-​2 中位 62.34（​响应中位 597 ms）​；​SoloSpec 28.83（​901 ms）​；​顺序计数 180.42</sub> | <sub>28/​31 正确率两模式一致；​SoloSpec 省 1,596 MiB VRAM；​首字 ~410 ms</sub> | <sub><a href="https://github.com/la6su/muse-glimmer-4060ti-bench">#121 la6su</a></sub> |
| <sub>24GB</sub> | <sub>NVIDIA RTX 3090 24GB（​3×3090 主机中的单卡）</sub> | <sub>llama.cpp b13413（​-​-​spec-​draft-​n-​max 16…</sub> | <sub>Unsloth UD-​IQ4_​XS +​ DFlash-​2 drafter…</sub> | <sub>short_​code 576 tok/​s（​low effort）​/​ 667（​off）​；​HumanEval 聚合墙钟 515 /​ 574</sub> | <sub>HumanEval 12/​164（​+​7.3pp vs Qwen4 同 reasoning low）​…</sub> | <sub><a href="https://github.com/sayomiyori/glimmer15-lab">#72 sayomiyori/​gl…</a></sub> |
| <sub>24GB</sub> | <sub>NVIDIA RTX 3090 24GB（​Glimmer-​3090 调优 CUDA 内核…</sub> | <sub>Glimmer-​3090（​llama.cpp fork…</sub> | <sub>Unsloth 官方 GGUF（​未修改）​+​ DFlash2</sub> | <sub>512 tok 111.3 /​ 8K 107.9 /​ 32K 112.4 /​ 128K 124.4…</sub> | <sub>Meta 推荐采样，​temperature=​1；​对 llama.cpp 基线解码 +​14–​26%、​预填 +​41–​69%</sub> | <sub><a href="https://github.com/OrtariaCore/Glimmer-3090">#93 OrtariaCore</a></sub> |
| <sub>24GB</sub> | <sub>NVIDIA RTX 3090 24GB（​glimmer-​turbo v0.6.0）</sub> | <sub>glimmer-​turbo v0.6.0</sub> | <sub>GGUF Q4_​K_​M（​glimmer-​turbo v0.6.0）</sub> | <sub>343.9 tok/​s ThoroughBench Low peak（​341.7 Voxel Castle Low…</sub> | <sub>1M ctx 下 TradingAgents-​Lab 3.99 min avg</sub> | <sub><a href="https://github.com/Systemcr/local-llm-benchmarks">#179 Systemcr/​loca…</a></sub> |
| <sub>24GB</sub> | <sub>RTX 3090 24GB（​300W）</sub> | <sub>llama-​server（​fused MLP kernels…</sub> | <sub>EXL3 4.0 bpw（​Meta INT4 目标 +​ 校准 DFlas…</sub> | <sub>code 307 tok/​s HumanEval /​ 286 GSM8K；​prose 102–​126（​266 sustained）​…</sub> | <sub>⚠ HumanEval 39/​40、​GSM8K 40/​40；​1M 下 3/​3 针 @500K &​amp; 908K</sub> | <sub><a href="https://github.com/danbunnell/muse-glimmer-1.5-rtx3090">#15 danbunnell</a></sub> |
| <sub>24GB</sub> | <sub>NVIDIA RTX 3090 24GiB（​M3TiS QAD W4A8）</sub> | <sub>M3TiS v2</sub> | <sub>官方 INT4 QAD fractional_​q4 (W4A8)​ +​ D…</sub> | <sub>288.3 tok/​s（​213.6 纯 Rust 编辑；​170+​ 长上下文）</sub> | <sub>1,024/​1,024 bit-​exact greedy parity</sub> | <sub><a href="https://github.com/CanadaApollo6/M3TiS">#178 CanadaApollo6…</a></sub> |
| <sub>24GB</sub> | <sub>RTX 3090 24GB（​13700K）</sub> | <sub>glimmer-​turbo patched llama.cpp…</sub> | <sub>Meta INT4 QAT +​ q8_​0 KV…</sub> | <sub>长上下文 C+​+​ 41 → 156 → 272 tok/​s（​stock → 一档 → turbo）​；​agent 会话 1.7–​2.1×</sub> | <sub>⚠ 同输出（​lossless draft trees）​；​server VRAM 17,882 MiB vs stock 19,150</sub> | <sub><a href="https://github.com/NevermindNilas/glimmer-turbo">#18 NevermindNila…</a></sub> |
| <sub>24GB</sub> | <sub>NVIDIA RTX 3090 24GB（​sm_​86，​262.5W…</sub> | <sub>glimmer-​forge v0.2.5…</sub> | <sub>Unsloth UD-​Q4_​K_​XL（​GGUF 原生存放）</sub> | <sub>spec-​bench ZE 261.2–​305.3 /​ Code Edit 938.6–​1,108.8（​EXACT_​MATCH）​…</sub> | <sub>同机 QEngine v2.7 Narrative 151.7 /​ code 214.3–​227.0…</sub> | <sub><a href="https://github.com/ApatheticMioz/glimmer-forge">#134 ApatheticMioz</a></sub> |
| <sub>24GB</sub> | <sub>NVIDIA RTX 4090 24GB（​i7-​14700K，​32 GB DDR5…</sub> | <sub>Basalt-​Ada（​CUDA-​graphed DFlash-​2…</sub> | <sub>Muse-​Glimmer-​1.5-​30B-​Unbound Basalt…</sub> | <sub>240.7 tok/​s DSpine LoRA v2 k=​8（​MTP3 184.7/​172.5，​无草稿 93.1；​457K 123.7）</sub> | <sub>⚠ ⚠ Unbound 去审查衍生权重；​gumbel-​sampling 1 agent 187→256 tok/​s…</sub> | <sub><a href="https://github.com/blockgameentity/the-glimmer-team">#156 blockgameenti…</a></sub> |
| <sub>24GB</sub> | <sub>NVIDIA RTX 4090 24GB（​L0xRE N/​150 全 CPU 卸载外实测…</sub> | <sub>L0xRE Runtime v0.3.3</sub> | <sub>L0xRE STQ PAIR1-​W18 V3-​Low</sub> | <sub>236.0 tok/​s sustained（​+​31–​42% vs UD/​ISTA；​N/​150 134/​150 xhigh）</sub> | <sub>Club 3090 134/​150 xhigh；​WT2 KLD 0.0477 /​ PPL 8.5490</sub> | <sub><a href="https://github.com/seanyourhighness/L0xRE-Runtime">#171 seanyourhighn…</a></sub> |
| <sub>24GB</sub> | <sub>NVIDIA TITAN RTX 24GB（​Turing sm_​75，​8K 上下文）</sub> | <sub>glimmer-​turbo-​sm75（​llama.cpp 非官方 sm_​75…</sub> | <sub>官方 INT4 +​ DFlash2</sub> | <sub>单请求中位 230.2（​Ollama llama-​server 基线 103.6，​2.22×）</sub> | <sub>8,192 token 单请求；​预热后约 16.7 GiB 显存；​RTX 2080 Ti 11 GiB 放不下</sub> | <sub><a href="https://github.com/munggae-dev/glimmer-turbo-sm75">#98 munggae-​dev</a></sub> |
| <sub>24GB</sub> | <sub>NVIDIA RTX 3090 24GB（​agentic playbook）</sub> | <sub>Strata（​alesha-​pro/​Strata bf172658）</sub> | <sub>packed INT4 +​ DFlash-​2 +​ 256K KV</sub> | <sub>227–​320（​&​lt;64K）​；​同机 llama.cpp Q4_​K DF2 126 live /​ 177 @130K</sub> | <sub>3/​3 长程编码任务通过、​0 脚本 bug；​136K 上下文占 36%；​同仓另测 M5 Max Sushi</sub> | <sub><a href="https://github.com/egemen-candir/muse-glimmer-agentic-playbook">#115 egemen-​candir</a></sub> |
| <sub>24GB</sub> | <sub>NVIDIA RTX 3090 24GB（​GA102，​350W，​裸机模块）</sub> | <sub>chaOS-​sn-​mc（​Rust 裸机 Ampere 模块 +​ QEMU 引…</sub> | <sub>官方 NVFP4（​CHGL4NV4 v1）​+​ DFlash-​2…</sub> | <sub>222.8 GPU /​ 267.0 wall（​v0.5.7 B=​16）​；​235.6 GPU +​ 8.00/​16 draft 接受</sub> | <sub>SHA-​256 一致性；​4 活跃 batch slot +​ 3 prefix slot；​VRAM 23,362/​24,576 MiB</sub> | <sub><a href="https://github.com/sub-net/chaOS-sn-mc-ampere">#81 sub-​net</a></sub> |
| <sub>24GB</sub> | <sub>RTX 4090 24GB（​400W，​~2.4GB 桌面占用）</sub> | <sub>llama.cpp CUDA sm_​89…</sub> | <sub>Meta QAD INT4 Q4_​K GGUF…</sub> | <sub>单流 code 190–​222 tok/​s；​100K 后续 146.6；​400K 后续 78–​118…</sub> | <sub>DFlash2 开启；​长上下文针召回已验证；​vs stock +​10–​13% 4 流 /​ +​38% 长上下文</sub> | <sub><a href="https://github.com/lucataco/Muse-Glimmer-1.5-RTX-4090">#14 lucataco</a></sub> |
| <sub>24GB</sub> | <sub>AMD Radeon RX 7900 XTX 24GB…</sub> | <sub>Citri（​Enigma LABZ 调优配置）</sub> | <sub>Unsloth UD-​Q4_​K_​XL +​ DFlash2</sub> | <sub>code 202 /​ prose 98</sub> | <sub>无超频无功耗调校；​峰值 23.3 GiB</sub> | <sub><a href="https://github.com/jarojarojaro-jaro/enigma-labz">#103 jarojarojaro-​…</a></sub> |
| <sub>24GB</sub> | <sub>Windows 11（​glimmer-​turbo-​win，​RTX 3090）</sub> | <sub>ApatheticMioz glimmer-​turbo Windows 原生…</sub> | <sub>Q4_​K +​ DFlash-​2</sub> | <sub>code 198–​199（​low）​/​ 140–​150（​high）​；​math 190–​214；​prose 122–​139</sub> | <sub>冷针 512,997-​token 提示仍 73.2 tok/​s；​secret 在 reasoning 中复现</sub> | <sub><a href="https://github.com/ApatheticMioz/glimmer-turbo-win">#57 ApatheticMioz</a></sub> |
| <sub>24GB</sub> | <sub>NVIDIA RTX 4090 24GB（​SAKPUNG W4A16 +​ DFlash-​…</sub> | <sub>SAKPUNG v0.3.4</sub> | <sub>Mixed NVFP4A16-​FP8 W4A16</sub> | <sub>196.4 tok/​s c=​1（​no-​draft 44.6；​4.40×）</sub> | <sub>0-​bit FP4 drift vs sm_​120a</sub> | <sub><a href="https://github.com/sakpung-dev/sakpung-muse">#186 sakpung-​dev/​s…</a></sub> |
| <sub>24GB</sub> | <sub>RTX 5090 Laptop 24GB（​GB20? 移动卡，​240W）</sub> | <sub>vLLM v2（​PR #75696 +​ 指数/​块 DFlash-​2 +​ SM…</sub> | <sub>Meta NVFP4 QAT +​ DFlash-​2…</sub> | <sub>reasoning 189.7（​peak 194.3）​tok/​s；​code 173.5；​greedy 198.5…</sub> | <sub>502K 针 PASS；​无 DFlash2 基线仅 41.3 tok/​s；​llama.cpp 备选 150.1 code /​ 768K</sub> | <sub><a href="https://github.com/batschu/Muse-Glimmer-1.5-30B-RTX5090M-vLLM">#16 batschu</a></sub> |
| <sub>24GB</sub> | <sub>AMD Radeon RX 7900 XTX 24GB…</sub> | <sub>citri（​Windows 原生移植）</sub> | <sub>Meta INT4 +​ Meta DFlash2</sub> | <sub>写 180 @2K /​ 163 @24K /​ 166 @59K /​ 131 @112K /​ 105 @324K；​读 1,659 @2K</sub> | <sub>19.2 GB 下载；​temp 1 /​ top-​p 0.95 /​ top-​k 64；​400W 满负载</sub> | <sub><a href="https://github.com/mldixdev/citri-museglimmer15-rx7900xtx-windows">#138 mldixdev</a></sub> |
| <sub>24GB</sub> | <sub>NVIDIA RTX 3090 24GB（​SM86…</sub> | <sub>baku2（​Rust +​ SM86 CUDA +​ AVX-​512 VNNI…</sub> | <sub>Q4_​K_​L GGUF（​最高 720K 上下文）</sub> | <sub>177.0 tok/​s Rust-​512 贪婪（​157.4；​EN-​256 79.3，​4K-​JA 83.3）</sub> | <sub>Rust-​512 sampled 163.2；​EN-​256 sampled 78.6…</sub> | <sub><a href="https://github.com/nukanoto/baku2">#148 nukanoto</a></sub> |
| <sub>24GB</sub> | <sub>NVIDIA RTX 3090 24GB（​QEngine 2.7）</sub> | <sub>QEngine 2.7（​MIT，​Rust/​CUDA）</sub> | <sub>GGUF 17.8 GB（​Unsloth UD-​Q4_​K_​XL 类）</sub> | <sub>文本 160 /​ 代码 288；​2 卡 243 /​ 411；​3 卡 339 /​ 590</sub> | <sub>2026-​12-​24 实测；​同仓支持 Mistral 5 Nano 与 Qwen4 多卡</sub> | <sub><a href="https://github.com/bpx03/QEngine">#124 bpx03</a></sub> |
| <sub>24GB</sub> | <sub>1–​2× RTX 3090 24GB（​llama.cpp Q4_​K）</sub> | <sub>lulakien 1M KV probe +​ DFlash-​2</sub> | <sub>Q4_​K</sub> | <sub>code 144–​269（​greedy）​；​1M 深度 decode 196（​accept 5.1）</sub> | <sub>needle 3/​3；​4 agent 短流 477–​540 聚合（​非单流）</sub> | <sub><a href="https://github.com/lulakien/muse-glimmer-1.5-30b-rtx3090">#63 lulakien</a></sub> |
| <sub>24GB</sub> | <sub>NVIDIA RTX 3090 24GB（​280W，​Ryzen 7 5800X3D…</sub> | <sub>glimmer-​turbo-​win +​ llama.cpp…</sub> | <sub>Muse Glimmer 1.5 Uncensored Q5_​K_​M +​…</sub> | <sub>写代码 138 /​ reasoning 166（​turbo-​win）​；​llama.cpp +​ Q5 95；​无草稿 29</sub> | <sub>⚠ 52/​52 checks 首轮通过；​⚠ 权重为 Uncensored 衍生（​AtomicChat GGUF）</sub> | <sub><a href="https://github.com/Cassiiopeia/muse-glimmer-1.5-3090-benchmark">#133 Cassiiopeia</a></sub> |
| <sub>24GB</sub> | <sub>RTX 3090 24GB（​300W）</sub> | <sub>vLLM 128K Auto launcher</sub> | <sub>Meta INT4 权重 +​ vLLM +​ DFlash-​2</sub> | <sub>长日志场景生成 ~131.5 tok/​s；​129K prompt 首 token 94.55 s，​缓存后 0.39 s</sub> | <sub>含 benchmark 客户端与 2026-​12-​19 实测</sub> | <sub><a href="https://github.com/Cesar7220/Muse-Glimmer-1.5-30B-RTX3090">#20 Cesar7220</a></sub> |
| <sub>24GB</sub> | <sub>NVIDIA RTX 3090 24GB（​Glimmer 3090 FITQ 1.0 T…</sub> | <sub>Glimmer 3090 (Ampere)</sub> | <sub>FITQ 1.0 T4 4.67bpw</sub> | <sub>115 tok/​s Python generation single stream（​256K English prose 45.5…</sub> | <sub>QuantMark Macro KL 0.008595 /​ 99.14% fidelity</sub> | <sub><a href="https://github.com/oneES1/glimmer-3090">#191 oneES1/​glimme…</a></sub> |
| <sub>24GB</sub> | <sub>RTX 3090 24GB（​262.5W 限功耗）</sub> | <sub>bgeneto 优化引擎</sub> | <sub>Q4_​K</sub> | <sub>code ~113 单流 /​ ~176 聚合@3 流；​两次 Q4_​K 单流 88.2 /​ 106.9</sub> | <sub>±10% run-​to-​run（​T=​1.0）​；​3×256K 上下文聚合 763（​非单流）</sub> | <sub><a href="https://github.com/bgeneto/muse-glimmer-3090">#64 bgeneto</a></sub> |
| <sub>24GB</sub> | <sub>Olares One ·​ RTX 5090 Laptop 24GB +​ 91GB RAM</sub> | <sub>Strata muse（​Olares One 配方）</sub> | <sub>ISTA-​DASLab GSQ-​RCO IQ3_​XXS…</sub> | <sub>short 113–​117 /​ 800-​token code 155 /​ 1000-​token essay 62；​105K 上下文 72.3</sub> | <sub>temperature 0，​effort none；​权重 12.63 GB +​ 草稿 1.65 GB +​ mmproj 2.06 GB</sub> | <sub><a href="https://github.com/Yushell/Muse-Glimmer-1.5-30B-GSQ-RCO-IQ3_XXS-Strata-Olares-One">#110 Yushell</a></sub> |
| <sub>24GB</sub> | <sub>NVIDIA RTX 5090 Laptop 24GB（​QALT v1.8.0）</sub> | <sub>QALT v1.8.0（​自研 CUDA）</sub> | <sub>官方 NVFP4 +​ DFlash-​2</sub> | <sub>100 请求 pooled decode 169.09（​自然停止 100/​100）​；​4K 预填 4,057 /​ decode 183.2…</sub> | <sub>exact checks 19/​19；​同仓 2×3090 12 请求均 195.4（​pooled 193.0）</sub> | <sub><a href="https://github.com/kea9997/QALT">#90 kea9997</a></sub> |
| <sub>24GB</sub> | <sub>AMD RX 7900 XT 20GB（​gfx1100，​ROCm，​256K）</sub> | <sub>llama.cpp +​ 11 个 RDNA3/​ROCm 补丁…</sub> | <sub>Unsloth UD-​Q3_​K_​XL +​ DFlash2 Q4_​K_​M…</sub> | <sub>code_​g 99.60（​+​27.8%）​/​ en_​g 51.22（​+​35.5%）​/​ tech_​g 73.50…</sub> | <sub>greedy 与 T=​1.0 两组；​code_​g 接受率 68.7%；​220K 安全水位峰值 18,602 MiB</sub> | <sub><a href="https://github.com/Theblackcat98/muse-glimmer-7900xt">#78 Theblackcat98</a></sub> |
| <sub>24GB</sub> | <sub>RTX 5090 Laptop /​ RTX 4000（​inordic 配置）</sub> | <sub>inordic optimized（​speed.py）</sub> | <sub>4-​bit</sub> | <sub>76 chat /​ 204 agent /​ 512 复制 /​ 4,632 读 36K（​live）</sub> | <sub>三机对比；​读 prompt 达 4,442–​4,482（​优化）</sub> | <sub><a href="https://github.com/inordic/Muse-glimmer-1-5-RTX5090M-RTX4000">#47 inordic</a></sub> |
| <sub>24GB</sub> | <sub>NVIDIA RTX A5000 24GB（​Ampere，​Rust +​ CUDA…</sub> | <sub>muse-​rs（​Rust +​ CUDA，​移植 DFlash-​2 图）</sub> | <sub>INT4 GGUF（​DFlash-​2 草稿）</sub> | <sub>40 tok/​s 带草稿 @321K（​无草稿约 34；​真实对话首轮 222→286）</sub> | <sub>无草稿单流约 34 tok/​s；​8 token 随行仅多 3 ms；​部分区间草稿反慢（​132/​148 vs 171/​168）</sub> | <sub><a href="https://github.com/atlasoft/muse-rs">#153 atlasoft</a></sub> |
| <sub>24GB</sub> | <sub>NVIDIA L4 22.5GB（​300 GB/​s，​INT4）</sub> | <sub>自研 L4 推理栈（​DFlash-​2 块扩散）</sub> | <sub>INT4（​14.2GB /​ 磁盘 14.7GB）​+​ DFlash-​2…</sub> | <sub>无草稿 15.8 /​ DFlash-​2 40.5（​2.57×，​17.1 GB）</sub> | <sub>MMMU Pro 15 题 11/​15（​78.6% completed）​；​3.96 接收/​步；​temp 0 确定性一致</sub> | <sub><a href="https://github.com/vblearnstowritecode/muse-glimmer-gpu">#139 vblearnstowri…</a></sub> |
| <sub>24GB</sub> | <sub>RTX 4090 24GB +​ 128GB DDR5…</sub> | <sub>llama.cpp 本地审计（​q8_​0 KV，​32768 ctx…</sub> | <sub>Unsloth UD-​Q4_​K_​XL（​15.69 GB…</sub> | <sub>UD-​Q4_​K_​XL 53.42/​53.44/​53.35（​mean 53.40）​tok/​s…</sub> | <sub>针测试全过；​Q4 比 Q5 快 30%，​剩 6.1 GiB vs 891 MiB VRAM</sub> | <sub><a href="https://github.com/adeism/muse-glimmer-1.5-30b-rtx4090-audit">#19 adeism</a></sub> |
| <sub>24GB</sub> | <sub>RTX 3090 24GB（​vLLM Ampere，​INT4 变体）</sub> | <sub>vLLM +​ Marlin/​Humming…</sub> | <sub>INT4-​vLLM /​ INT4-​Hybrid /​ W4</sub> | <sub>INT4-​vLLM prose 95 /​ code 333；​Meta INT4 plugin prose 79 /​ code 324…</sub> | <sub>Top-​1 90.21% /​ 92.67%（​W4）​vs BF16；​GSM8K 0.9727；​C4 聚合 206–​210（​非单流）</sub> | <sub><a href="https://github.com/guilhermedemelocabral/muse-glimmer-1.5-int4-vllm-ampere">#54 guilhermedeme…</a></sub> |
| <sub>24GB</sub> | <sub>NVIDIA RTX 3090 24GB（​YURI-​1M，​Strata v0.2.38）</sub> | <sub>Strata v0.2.38（​YURI-​1M sm_​86 补丁 +​ KVQS…</sub> | <sub>YURI IQ2_​XS /​ IQ3_​XXS +​ dflash-​Q4_​K…</sub> | <sub>IQ2_​XS 1M：​334.3 code-​edit 突发 /​ 136.3 greedy /​ 82.9 Lossless DFlash-​2…</sub> | <sub>1M 落在 16GB 消费卡；​50/​50 Refusal-​50；​math/​code/​logic 全过…</sub> | <sub><a href="https://github.com/nexuslinkproductions/Muse-Glimmer-1.5-30B-YURI-1M">#92 nexuslinkprod…</a></sub> |
| <sub>24GB</sub> | <sub>AMD RX 7900 XTX 24GB（​Citri Vulkan）</sub> | <sub>Citri（​RX 7900 XTX /​ XT Vulkan 引擎）</sub> | <sub>INT4（​15.69 GB）​+​ Meta DFlash2 drafter…</sub> | <sub>Python DFlash2 143.24（​无草稿 42.92）​；​English DFlash2 103.71（​无草稿 42.90）</sub> | <sub>Strata 冻结提示词对照；​单卡 7900 XTX/​XT；​视觉投影开启</sub> | <sub><a href="https://github.com/kazuho/citri-museglimmer15-rx7900xtx">#95 kazuho</a></sub> |
| <sub>24GB</sub> | <sub>NVIDIA RTX 4090 24GB（​Windows C+​+​20/​CUDA）</sub> | <sub>glimmer（​C+​+​20/​CUDA，​Ada Tensor-​Core 核）</sub> | <sub>INT4-​Q4_​K（​15.7 GB，​张量切分重排）​+​ DFlash-​2</sub> | <sub>T=​1 原始 56.76（​约 93.5% GDDR6X roofline）​…</sub> | <sub>视觉塔自动放 GPU 1（​RTX 3060 3.58 GiB）​，​不占 4090 KV 显存；​0 寄存器溢出</sub> | <sub><a href="https://github.com/webhead2oo9/glimmer">#113 webhead2oo9</a></sub> |
| <sub>32GB</sub> | <sub>NVIDIA RTX 5090 32GB（​SM120，​CUDA 13.5，​Linux）</sub> | <sub>Outshine（​Blood 0.0.23 +​ CUDA…</sub> | <sub>官方 Muse-​Glimmer-​1.5-​30B-​NVFP4…</sub> | <sub>580 tok/​s 编码轮贪婪（​20 次代码编辑 586；​同机 Loopy 352 /​ Infernix 409…</sub> | <sub>与官方权重逐字节一致，​仅草稿量化；​160 轮 Claude Code 会话实测</sub> | <sub><a href="https://github.com/sddamico/outshine-engine">#151 sddamico</a></sub> |
| <sub>32GB</sub> | <sub>RTX 5090 32GB（​CUDA/​CUTLASS 原生）</sub> | <sub>filliptm muse-​glimmer-​cuda…</sub> | <sub>NVFP4</sub> | <sub>428.2 coding /​ 423.1 JSON（​DFlash-​2 无损）</sub> | <sub>16/​16 质量 gate；​768/​768 位精确；​聚合另计</sub> | <sub><a href="https://github.com/filliptm/muse-glimmer-cuda">#50 filliptm</a></sub> |
| <sub>32GB</sub> | <sub>NVIDIA RTX 5090 32GB（​Blackwell sm_​120a…</sub> | <sub>glimmer-​rs-​5090（​从零 Rust +​ sm_​120a CUDA…</sub> | <sub>官方 Muse-​Glimmer-​1.5-​30B-​NVFP4 +​ 内置 D…</sub> | <sub>417.6 tok/​s 平均（​408.9 两组平均；​含 prefill/​传输 366.5；​原始 M=​1 85.3 /​ @2K 80.5）</sub> | <sub>91.5% 实测 GDDR7 roofline；​32 并发 DFlash2 4,895.0…</sub> | <sub><a href="https://github.com/jbrower95/glimmer-rs-5090">#163 jbrower95</a></sub> |
| <sub>32GB</sub> | <sub>NVIDIA RTX 5090 32GB 575W…</sub> | <sub>amperegen</sub> | <sub>官方 NVFP4 +​ DFlash2 b=​16 +​ 50L Vision</sub> | <sub>412 tok/​s avg（​1,018 peak，​6 域平均）</sub> | <sub>—</sub> | <sub><a href="https://github.com/sunjeewa/amperegen">#176 sunjeewa/​ampe…</a></sub> |
| <sub>32GB</sub> | <sub>NVIDIA RTX 5090 32GB（​FLYX 投机解码）</sub> | <sub>FLYX</sub> | <sub>UD-​IQ2_​M +​ DFlash2</sub> | <sub>405.6 tok/​s（​UD-​IQ2_​M +​ DFlash2；​INT4-​Q4_​K 199.6 chat_​short）</sub> | <sub>无损投机验证</sub> | <sub><a href="https://github.com/enwove/flyx">#175 enwove/​flyx</a></sub> |
| <sub>32GB</sub> | <sub>NVIDIA RTX 5090 32GB（​phylotic .jane）</sub> | <sub>phylotic（​零重打包 .jane 格式，​CUDA sm_​120a）</sub> | <sub>官方 NVFP4-​g16（​Stock，​未去审查）</sub> | <sub>355.4 /​ 357.9（​154 题套件）​；​475 @64K；​221–​262 @1M</sub> | <sub>NVFP4 KV 与 FP32 cos=​0.999999；​154 题 128/​154（​83.1%）​…</sub> | <sub><a href="https://github.com/saddestmartian/phylotic">#116 saddestmartia…</a></sub> |
| <sub>32GB</sub> | <sub>NVIDIA RTX 5090 32GB（​jade 引擎）</sub> | <sub>jade（​自研 C+​+​/​CUDA，​RTX 5090）</sub> | <sub>官方 NVFP4 +​ 官方 DFlash-​2（​INT4 GGUF 草稿）</sub> | <sub>reasoning 257 /​ chat 186 /​ edits 450（​无投机约 104）</sub> | <sub>32K 提示后生成维持 242 tok/​s；​1M 上下文 490–​614（​Qwen4 同引擎）</sub> | <sub><a href="https://github.com/c4pt0r/jade">#83 c4pt0r</a></sub> |
| <sub>32GB</sub> | <sub>NVIDIA RTX 5090 32GB（​sm_​120a，​mengine）</sub> | <sub>mengine v1.1（​自研 C+​+​20/​CUDA…</sub> | <sub>⚠ NVFP4 +​ Abliterated v2…</sub> | <sub>tg256 766–​917（​no-​spec 97）​；​coding-​turn1 482–​651；​retrieval 1,179</sub> | <sub>⚠ JBB-​50 拒绝 0/​50；​KL 0.01272（​ans）​；​⚠ 默认去审查 v2 权重</sub> | <sub><a href="https://github.com/satellitedown/mengine">#87 satellitedown</a></sub> |
| <sub>32GB</sub> | <sub>NVIDIA RTX 5090 32GB（​SAKPUNG Mixed NVFP4A16-​…</sub> | <sub>SAKPUNG v0.3.4</sub> | <sub>Mixed NVFP4A16-​FP8 5.20bpw</sub> | <sub>252.6 tok/​s T=​0（​T=​0.35 226.5；​step 13.87 ms）</sub> | <sub>0-​bit FP4 drift vs HybNV4 reference</sub> | <sub><a href="https://github.com/sakpung-dev/sakpung-muse">#185 sakpung-​dev/​s…</a></sub> |
| <sub>32GB</sub> | <sub>RTX 5090（​sm_​120a）</sub> | <sub>自写 CUDA kernels +​ Rust 服务 +​ DSpark 投机解…</sub> | <sub>Meta NVFP4 QAT +​ DFlash-​2（​DSpark）</sub> | <sub>单流 240.9 tok/​s；​B=​8 227.4/​流（​1,819 聚合）​；​B=​80 79.0/​流（​6,321.7 聚合）</sub> | <sub>⚠ B=​80/​K=​6/​T=​256 接受 83.5%；​结构化 completion 单流 &​gt;400 tok/​s</sub> | <sub><a href="https://github.com/surya501/muse-glimmer-5090">#28 surya501</a></sub> |
| <sub>32GB</sub> | <sub>RTX 5090 32GB</sub> | <sub>vLLM（​upstream nightly）</sub> | <sub>Meta NVFP4 QAT +​ DFlash-​2</sub> | <sub>单请求 204 tok/​s（​6 次中位 155–​350）​；​4 并发 476 聚合（​113–​301/​流）</sub> | <sub>草稿命中率随提示变化；​同机 Qwen4-​35B-​A3B 对比 262 tok/​s /​ 17,900 prefill</sub> | <sub><a href="https://github.com/leo-dcfa/muse-glimmer-1.5-vllm-rtx5090">#30 leo-​dcfa</a></sub> |
| <sub>32GB</sub> | <sub>AMD Radeon AI PRO R9700 32GB…</sub> | <sub>radiance 2.11.0（​RDNA4 调优构建）</sub> | <sub>GGUF Q4（​权重 16.1 GiB +​ 5.3 GiB cache…</sub> | <sub>代码 190 /​ 文件编辑 390 /​ 工具环 94 /​ 散文 93；​BetterBench 160；​4 流聚合 271</sub> | <sub>91 题端到端 346 s（​stock 402）​；​63K 深度单步 46 ms；​5 级棋类 159/​159 隐藏测试</sub> | <sub><a href="https://github.com/Spizzerp/muse-glimmer-1.5-r9700-radiance">#85 Spizzerp</a></sub> |
| <sub>32GB</sub> | <sub>Whizzfer 引擎（​NVFP4 +​ DFlash-​2）</sub> | <sub>Whizzfer（​官方 NVFP4 +​ DFlash-​2）</sub> | <sub>NVFP4 QAT</sub> | <sub>183 单流；​tool calls 183.1 /​ 123K warm 127.6 /​ 123K cold 116.6</sub> | <sub>1.25–​1.90× vs baseline；​3/​3 needle @123K；​99.98% prefix hit warm</sub> | <sub><a href="https://github.com/WhizzleWhizzle/whizzfer">#65 WhizzleWhizzl…</a></sub> |
| <sub>32GB</sub> | <sub>RTX 5090 32GB（​INT4，​官方）</sub> | <sub>Meta muse-​inference（​blog 官方表）</sub> | <sub>INT4 QAT（​INT4w/​INT8a）</sub> | <sub>271.8 /​ 257.5 /​ 246.7 /​ 251.6 /​ 230.3 /​ 182.7</sub> | <sub>128K 输入时仍有 182.7 tok/​s；​官方单请求峰值</sub> | <sub><a href="https://research.meta.ai/blog/muse-glimmer-1-5">#2 Meta 官方博客 ·​ I…</a></sub> |
| <sub>32GB</sub> | <sub>NVIDIA RTX 5090 32GB（​BFuzed4.46，​单请求）</sub> | <sub>BFuzed（​自研位平面重建引擎）</sub> | <sub>BFuzed4.46（​16.6GB 文件，​4.46 bpw）</sub> | <sub>conversation 181 /​ code 376 /​ highest 2,049（​单请求，​temp 0.6）</sub> | <sub>KLD 0.012166 /​ Top-​1 96.97%（​FP32 exact 参考）​，​优于同体积 UD-​Q4_​K_​XL…</sub> | <sub><a href="https://github.com/BFuzed/BFuzed">#132 BFuzed</a></sub> |
| <sub>32GB</sub> | <sub>AMD RX 9070 XT 16GB +​ Radeon AI PRO R9700 32…</sub> | <sub>Radiance 2.13.0</sub> | <sub>huihui abliterated IQ4R-​V4 (GPTQ)</sub> | <sub>174 tok/​s on coding turns（​⚠ 去审查衍生）</sub> | <sub>⚠ IQ4R-​V4 calibrated；​vision tower in RAM</sub> | <sub><a href="https://github.com/kr4ckhe4d/local-llm-benchmarks">#189 kr4ckhe4d/​loc…</a></sub> |
| <sub>32GB</sub> | <sub>RTX 5090 32GB（​Unsloth Desktop）</sub> | <sub>Unsloth Desktop /​ llama.cpp</sub> | <sub>UD-​Q4_​K_​XL（​15.69 GB…</sub> | <sub>170 tok/​s（​Unsloth 官方）</sub> | <sub>vs QAT 参考：​mean KLD 0.01330（​Meta 自带 GGUF 0.01348）​；​top-​1 99.31%</sub> | <sub><a href="https://unsloth.ai/docs/models/muse-glimmer">#12 Unsloth 官方文档</a></sub> |
| <sub>32GB</sub> | <sub>RTX 5090 32GB（​NVFP4，​官方）</sub> | <sub>Meta muse-​inference（​blog 官方表）</sub> | <sub>NVFP4 QAT（​Blackwell 原生）</sub> | <sub>258.6 /​ 258.5 /​ 254.5 /​ 245.6 /​ 226.7 /​ 162.1</sub> | <sub>DFlash2 投机解码；​batch=​1；​16 token/​step</sub> | <sub><a href="https://research.meta.ai/blog/muse-glimmer-1-5">#1 Meta 官方博客 ·​ I…</a></sub> |
| <sub>32GB</sub> | <sub>RTX 5090 32GB（​NVFP4，​1M ctx）</sub> | <sub>vLLM +​ Triton 融合（​patch_​muse_​fusions.py…</sub> | <sub>NVFP4 QAT（​W4A4）</sub> | <sub>161 prose /​ 341–​376 reasoning（​峰值 433）​/​ 256–​296 code @T1.0</sub> | <sub>C4 聚合 818–​878（​246/​流）​；​1M 全上下文；​DFlash 15</sub> | <sub><a href="https://github.com/mxfp0/Muse-Glimmer-1.5-30B-NVFP4-RTX-5090">#37 mxfp0</a></sub> |
| <sub>32GB</sub> | <sub>AMD Radeon AI PRO R9700 32GB…</sub> | <sub>llama.cpp 修补版 HIP（​210W/​300W 对照 Vulkan）</sub> | <sub>官方 GGUF Q4 +​ DFlash-​2 +​ Vision…</sub> | <sub>code 中位 130.09 /​ 峰 178.11（​300W，​Vulkan 67.84）​…</sub> | <sub>step 81.5→44.02 ms（​1.85×）​；​短 TTFT 366.2→198.3 ms；​峰值 23.78 GiB @256K</sub> | <sub><a href="https://github.com/ruuts/muse-glimmer-1.5-r9700">#94 ruuts</a></sub> |
| <sub>32GB</sub> | <sub>Tenstorrent Blackhole P150A 32GB GDDR6</sub> | <sub>TT-​Metalium 自研内核（​8 银行 GDDR6，​512K）</sub> | <sub>BFP4 全量（​bfp4_​all）​/​ BF16 混合…</sub> | <sub>tg128 21.06 @d0（​BFP4）​/​ 20.44 @64K /​ 17.69 @512K…</sub> | <sub>⚠ Spec-​Bench 120 题 overall 74.97（​BFP4）​/​ 70.13（​mixed）​；​mean accept 5.22</sub> | <sub><a href="https://github.com/iwht-rgen/muse-glimmer-p150a">#82 iwht-​rgen</a></sub> |
| <sub>32GB</sub> | <sub>NVIDIA RTX 5090 32GB（​BFuzed8.19，​单请求）</sub> | <sub>BFuzed（​自研位平面重建引擎）</sub> | <sub>BFuzed8.19（​30.5GB 文件，​8.19 bpw）</sub> | <sub>conversation 115 /​ code 195 /​ highest 1,849（​单请求，​temp 0.6）</sub> | <sub>KLD 0.000101 /​ Top-​1 99.70%（​FP32 exact 参考）​…</sub> | <sub><a href="https://github.com/BFuzed/BFuzed">#131 BFuzed</a></sub> |
| <sub>32GB</sub> | <sub>NVIDIA RTX 5090 32GB（​BFuzed16，​单请求）</sub> | <sub>BFuzed（​自研位平面重建引擎）</sub> | <sub>BFuzed16（​lossless BF16，​40.6GB 文件）</sub> | <sub>conversation 65 /​ code 128 /​ highest 230（​单请求，​temp 0.6）</sub> | <sub>KLD 0.000007 /​ Top-​1 99.95%（​FP32 exact 参考，​混合文本）​…</sub> | <sub><a href="https://github.com/BFuzed/BFuzed">#130 BFuzed</a></sub> |
| <sub>32GB</sub> | <sub>NVIDIA RTX 5090 32GB（​vLLM 0.36.0 +​ 融合零同步 INT…</sub> | <sub>vLLM 0.36.0 +​ Fused Zero-​Sync Triton N…</sub> | <sub>官方 NVFP4 +​ INT4(Q4_​0)​ NoPE-​Indexer 4…</sub> | <sub>64.5 tok/​s ± 0.07 256k c=​1（​4k 默认 +​13.9%；​1k 极限 65.2 ± 0.00，​+​15.3%…</sub> | <sub>零-​shot INT4 精度 99.62 ± 0.38%（​4k）​/​ 100%（​16k–​64k）​/​ 98.5 ± 1.5%（​128k）​…</sub> | <sub><a href="https://github.com/LUOXIAO92/Muse-Glimmer-1.5-30B-sparse-attention">#167 LUOXIAO92</a></sub> |
| <sub>32GB</sub> | <sub>Intel Arc Pro B70 32GB（​B-​Line，​1M 上下文）</sub> | <sub>B-​Line（​B70 长上下文调优）</sub> | <sub>官方 INT4 4-​bit</sub> | <sub>36–​67K 177 /​ 103–​126K 162 /​ 228K 144 /​ 505K 114</sub> | <sub>带图像输入；​10/​10 或 8/​10 长上下文通过率</sub> | <sub><a href="https://github.com/otaliptus/glimmer-1.5-b70">#108 otaliptus</a></sub> |
| <sub>32GB</sub> | <sub>RTX 5090（​NVFP4，​GEMV 优化）</sub> | <sub>bloomery attention GEMV 核</sub> | <sub>NVFP4</sub> | <sub>31.9 → 82.2（​+​157.7%）​；​depth 4096 31.78 → 81.2</sub> | <sub>⚠ PR 一手 A/​B；​置信区间 ±0.24</sub> | <sub><a href="https://github.com/midagedev/bloomery/pull/1390">#38 midagedev/​blo…</a></sub> |
| <sub>32GB</sub> | <sub>AMD Instinct MI50 32GB（​gfx906，​HIP Wave64）</sub> | <sub>自研 HIP grouped 核（​可选 DFlash-​2 W4A16）</sub> | <sub>Meta 官方 QAT INT4 W4A8（​grouped 核）</sub> | <sub>29.3（​target 单流）​；​DFlash-​2 block=​16 56.53（​Python 代码，​2.08×）​；​1M 位置 2.42</sub> | <sub>KV prefix 复用 TTFT 21.3 s → 227.4 ms；​~14.1 GiB @8K；​1M 3/​3 针召回（​首/​中/​尾）</sub> | <sub><a href="https://github.com/remiehneppo/muse-glimmer-1.5-gfx906">#140 remiehneppo</a></sub> |
| <sub>32GB</sub> | <sub>Intel Arc Pro B65 32GB（​20 Xe 核）</sub> | <sub>xe-​serve 0.17.0-​rc.1</sub> | <sub>INT4 QAT（​fractional_​q4，​INT4 KV）</sub> | <sub>29.19 串行 /​ 67.09 DFlash-​2 K15（​接受 12-​20%）</sub> | <sub>非官方验证卡；​C1；​reasoning xhigh；​精度 gate 见 issue</sub> | <sub><a href="https://github.com/SergiioB/xe-serve/issues/209">#33 SergiioB xe-​s…</a></sub> |
| <sub>32GB</sub> | <sub>Tenstorrent Blackhole P150a 32GB…</sub> | <sub>tt-​muse（​Rust bare-​metal RV32IM 内核…</sub> | <sub>官方 NVFP4（​417 个设备常驻矩阵 14.91 GB）</sub> | <sub>28.1 tok/​s Plain B=​1 无草稿（​DFlash2 B=​8 52.2–​58.1 /​ B=​16 51.4–​64.4）</sub> | <sub>DFlash2 贪婪一致性 511/​512（​EN/​JA/​Code/​Math）​…</sub> | <sub><a href="https://github.com/yayoimizuha/tt-muse">#145 yayoimizuha</a></sub> |
| <sub>32GB</sub> | <sub>Apple M2 Pro 32GB（​~200 GB/​s 统一内存…</sub> | <sub>MLX 原生零拷贝 NVFP4 引擎 +​ Metal 融合内核（​P2 实验）</sub> | <sub>Meta NVFP4 官方权重（​MLX 零拷贝）​+​ DFlash-​2…</sub> | <sub>基线 10.42 → P2 12.70–​12.91（​+​21.9–​23.9%）​；​math 17.29–​21.23（​接受 86.8%）</sub> | <sub>math 子集 20/​20；​P2 +​ DFlash-​2 2 轮 257.4 s vs 基线 393.4 s（​1.53×）​…</sub> | <sub><a href="https://github.com/McStudBacon/mac-llm-limits">#69 McStudBacon/​m…</a></sub> |
| <sub>32GB</sub> | <sub>Tenstorrent Blackhole p150a 32GB GDDR6（​单卡）</sub> | <sub>TTNN v7（​Blackhole，​自定义 DRAM-​streaming 内…</sub> | <sub>BFP4-​GPTQ 目标 +​ BF16 DFlash-​2…</sub> | <sub>BFP4-​GPTQ 40.21 code /​ 32.71 prose；​INT4 40.95/​40.50…</sub> | <sub>512K DFlash-​2 41.37 tok/​s；​BFP4-​GPTQ accept 2.00/​15…</sub> | <sub><a href="https://github.com/duycaoxyz/muse-glimmer-1.5-p150a">#70 duycaoxyz/​mus…</a></sub> |
| <sub>32GB</sub> | <sub>NVIDIA RTX 5090 32GB（​sm_​120，​单卡 vLLM）</sub> | <sub>vLLM 0.35 +​ 自研 SM120 FP8→FP16 注意力…</sub> | <sub>官方 NVFP4（​W4A16/​W4A4 混合）​+​ DFlash-​2…</sub> | <sub>c=​1 233.9–​254.4（​Math 389 /​ Vision 393）​；​c=​8 聚合 897.7</sub> | <sub>PPL 2.8216（​Top-​1 94.79% vs W4A16，​5/​5 EXACT needle）​…</sub> | <sub><a href="https://github.com/jakubjasionka/muse-glimmer-1.5-30b-rtx5090-vllm">#84 jakubjasionka</a></sub> |
| <sub>32GB</sub> | <sub>NVIDIA RTX 5090 32GB（​sm_​120a…</sub> | <sub>mengine-​rtx5090-​opt（​mengine 16 文件无损优化）</sub> | <sub>官方 NVFP4 +​ DFlash-​2…</sub> | <sub>coding-​turn1 424.4（​5.54 tok/​rnd）​/​ turn2 294.1；​tg256 821–​929</sub> | <sub>CUDA 13.5；​对比 llama.cpp Q4_​K_​M 173.9 提速 2.44×；​预算 20.58 GiB</sub> | <sub><a href="https://github.com/vallejomoratomas-source/muse-glimmer-1.5-rtx5090-cuda">#101 vallejomorato…</a></sub> |
| <sub>48GB+</sub> | <sub>NVIDIA V100 16/​32GB（​sm80/​sm86…</sub> | <sub>native fractional_​q4 backend +​ vLLM se…</sub> | <sub>Meta fractional_​q4…</sub> | <sub>V100 250W 单流 prose 160 /​ code 401 /​ counting 691 tok/​s…</sub> | <sub>⚠ 8 用户聚合；​180W 档 141/​352/​604；​同权重 3090 lossless</sub> | <sub><a href="https://github.com/snailbrainx/muse-glimmer-1.5-sm80">#31 snailbrainx</a></sub> |
| <sub>48GB+</sub> | <sub>NVIDIA RTX PRO 6000 Blackwell Workstation 96…</sub> | <sub>SGLang 定制（​Wave 11，​SM120 NVFP4 KV 内核 +​…</sub> | <sub>Meta NVFP4 QAD +​ DFlash-​2…</sub> | <sub>422.9 低思考 /​ 342.7 高思考 tok/​s（​c=​1）​；​code T0 272.9 /​ T1 169.7…</sub> | <sub>Wave 11：​c=​1 值为 DFlash-​2 接受后有效吞吐；​c=​64 为并发聚合不计单流；​初始化可用 VRAM 2.00 GB</sub> | <sub><a href="https://github.com/SSHdotCodes/muse-glimmer-1.5-sm120">#66 SSHdotCodes</a></sub> |
| <sub>48GB+</sub> | <sub>2× RTX 3090 24GB（​NVFP4）</sub> | <sub>LogosIsLife vLLM 配方</sub> | <sub>NVFP4 +​ Exact INT4</sub> | <sub>tool 337 /​ SQL 322 /​ code 314 /​ math 311 /​ image 307 /​ JSON 301…</sub> | <sub>结构化 300+​ 单流；​8 流聚合 ~520（​非单流）​；​515K 提示下降 16 tok/​s</sub> | <sub><a href="https://github.com/LogosIsLife/muse-1.5-nvfp4-2x3090">#62 LogosIsLife</a></sub> |
| <sub>48GB+</sub> | <sub>2× RTX PRO B5000 +​ A4000（​4 GPU 异构）</sub> | <sub>nvblink v0（​异构推理引擎）</sub> | <sub>NVFP4（​官方 .pte）</sub> | <sub>320.0 output tok/​s（​4GPU 异构）​/​ 299.8（​2× B5000 DP）</sub> | <sub>117.21 turns/​min；​3 层前缀缓存 63-​64% 命中</sub> | <sub><a href="https://github.com/jbellis/nvblink">#49 jbellis/​nvbli…</a></sub> |
| <sub>48GB+</sub> | <sub>NVIDIA CMP 170HX /​ A100 80GB…</sub> | <sub>amperegen v0.4.1（​裸机 C+​+​20/​CUDA 单二进制）</sub> | <sub>官方 NVFP4 +​ DFlash-​2（​50L Vision）</sub> | <sub>252.33 均值（​域均 240.05 几何）​；​pp512_​tg128 632.26 峰值；​json 315.75</sub> | <sub>mean tau 6.04；​内置 /​dashboard；​兼容 24GB+​ 显卡</sub> | <sub><a href="https://github.com/sunjeewa/Muse-Glimmer-1.5-NVFP4-CMP-170HX-amperegen">#96 sunjeewa</a></sub> |
| <sub>48GB+</sub> | <sub>NVIDIA RTX PRO 6000 Blackwell 96GB…</sub> | <sub>ExLlamaV3 +​ DFlash-​2（​agentic code）</sub> | <sub>EXL3-​SC-​QAD 1.93bpw（​6.75GB GPU，​推荐档）</sub> | <sub>248.24（​agentic code，​DFlash-​2，​2.36× 基线 105.19）</sub> | <sub>WikiText-​2 PPL 8.15（​BF16 teacher 6.04）​·​ KL med 0.143…</sub> | <sub><a href="https://github.com/Yash456k/Muse-Glimmer-1.5-30B-EXL3-ToolCal">#128 Yash456k</a></sub> |
| <sub>48GB+</sub> | <sub>NVIDIA RTX PRO 6000 Blackwell 96GB…</sub> | <sub>ExLlamaV3 +​ DFlash-​2（​agentic code）</sub> | <sub>EXL3-​SC-​ToolCal 1.88bpw…</sub> | <sub>222.2（​agentic code，​DFlash-​2，​2.11× 基线）</sub> | <sub>WikiText-​2 PPL 8.58 ·​ KL med 0.209 /​ mean 0.459 ·​ Top-​1 74.42%…</sub> | <sub><a href="https://github.com/Yash456k/Muse-Glimmer-1.5-30B-EXL3-ToolCal">#129 Yash456k</a></sub> |
| <sub>48GB+</sub> | <sub>4× RTX 3090 24GB（​TP4，​Full BF16 1M）</sub> | <sub>vLLM #75696 +​ PyNCCL +​ DFlash-​2</sub> | <sub>BF16（​NVFP4 drafter）</sub> | <sub>220.6 R1 /​ 148.5 C1（​Full BF16）</sub> | <sub>quality GOLD/​PASS（​99.36% comb）​；​4-​bit 档 358.0 R1</sub> | <sub><a href="https://github.com/TheInfamousJrod/muse-glimmer-1.5-30b-sm86-sm120-tuning">#41 TheInfamousJr…</a></sub> |
| <sub>48GB+</sub> | <sub>RTX PRO 5000 72GB（​SM120，​1×）</sub> | <sub>Linux NVFP4 recipe</sub> | <sub>NVFP4 +​ MXFP8 prefill</sub> | <sub>192.54 /​ 210.95（​two-​turn coding）</sub> | <sub>32K 针通过，​近 1M 失败；​TTFT 5→853s</sub> | <sub><a href="https://github.com/joneswatw46/muse-30b-rtx5000">#46 joneswatw46</a></sub> |
| <sub>48GB+</sub> | <sub>2× Tesla V100-​SXM2 32GB（​NVLink2，​TP2）</sub> | <sub>llama.cpp e922afc6e +​ Volta 补丁</sub> | <sub>UD-​Q4_​K_​XL</sub> | <sub>code 191.1（​峰 212.8）​/​ reasoning 104.3 /​ 32K 254.0 /​ 128K 224.3</sub> | <sub>C2/​C4 聚合 172.1 /​ 174.9；​Hard IQ 峰值 323.8</sub> | <sub><a href="https://github.com/kukukalaz/llama-volta-glimmer">#40 kukukalaz lla…</a></sub> |
| <sub>48GB+</sub> | <sub>RTX PRO 6000 Blackwell 96GB（​Colab G4）</sub> | <sub>llama.cpp 76559a2 /​ vLLM 0.35.0</sub> | <sub>INT4 Q4_​K /​ Q8_​0 /​ BF16</sub> | <sub>171.86 Q4_​K+​DFlash（​峰值 207.4）​；​BF16 25.2</sub> | <sub>peak 聚合 726.14 @C32（​非单流）​；​32K BF16 36.66 @C4</sub> | <sub><a href="https://github.com/thehenrylabsdev/muse-glimmer-1.5-benchmark">#36 thehenrylabsd…</a></sub> |
| <sub>48GB+</sub> | <sub>AMD Strix Halo（​gfx1151，​128GB）</sub> | <sub>snailbrainx llama.cpp patches…</sub> | <sub>Q4_​K +​ DFlash-​2</sub> | <sub>lists 155.1 /​ code 64.1 /​ prose 34.7；​长上下文 39.1–​50.3</sub> | <sub>prefill 2.01–​2.41× vs upstream；​12,819 tok 多轮 67.5 vs 12.6</sub> | <sub><a href="https://github.com/snailbrainx/muse-glimmer-1.5-strix-halo">#56 snailbrainx</a></sub> |
| <sub>48GB+</sub> | <sub>NVIDIA RTX PRO 6000 Blackwell Max-​Q 96GB</sub> | <sub>TensorFold CUDA（​NVFP4 W4A4 +​ DFlash-​2）</sub> | <sub>TensorFold NVFP4 W4A4…</sub> | <sub>一般生成 6 题中位 145.86 tok/​s（​旧 llama.cpp Q4_​K 75.73，​1.93×）</sub> | <sub>⚠ 英日翻译 24 件 33.976 s → 22.942 s；​⚠ 自定 NVFP4 W4A4 权重，​与官方量化不混比</sub> | <sub><a href="https://github.com/rluisr/Muse-Glimmer-1.5-30B-tensorfold-receipe">#73 rluisr/​Muse-​G…</a></sub> |
| <sub>48GB+</sub> | <sub>2× AMD Radeon RX 7900 XTX 24GB…</sub> | <sub>llama.cpp fork（​TP2 +​ HIP P2P +​ RDNA3 验…</sub> | <sub>Muse-​Glimmer 1.5 30B INT4…</sub> | <sub>C+​+​ 130.37（​固定）​/​ 韩文 prose 46.95（​固定 39.30，​+​19.4%）​…</sub> | <sub>吞吐测量，​未评测质量；​prose 输出在 300–​368 token 后分歧</sub> | <sub><a href="https://github.com/ushotmireal/muse-glimmer-rdna3">#75 ushotmireal/​m…</a></sub> |
| <sub>48GB+</sub> | <sub>NVIDIA L40S 48GB（​sm_​89，​单卡 vLLM）</sub> | <sub>vLLM 0.35（​sparkDash 基准，​1M 上下文）</sub> | <sub>官方 NVFP4 +​ 官方 DFlash assistant…</sub> | <sub>散文 107.05（​4 流聚合 350.67）​；​计数 354.11（​4 流聚合 977.34）</sub> | <sub>sparkDash 六类 97.1%（​QA 98.0 /​ 推理 98.5 /​ GSM8K Platinum 100）​；​1M 检索 3/​3</sub> | <sub><a href="https://github.com/gionatamettifogo/Muse-Glimmer-1.5-30B-NVFP4-NVIDIA-L40S-vLLM">#86 gionatamettif…</a></sub> |
| <sub>48GB+</sub> | <sub>NVIDIA CMP 170HX 80GB（​GA100 sm80，​175W）</sub> | <sub>vLLM 0.35 dev（​BF16 KV…</sub> | <sub>W8A8 INT8 /​ LiberShift W8A8（​Recipe）</sub> | <sub>Recipe 40.1 @C1（​BF16 20.9 /​ W8A8 31.3）​；​C4 147.6；​C16 459.3</sub> | <sub>prefill 受 175W 功耗限制；​BF16 tensor core；​GSM8K 等质量见 README</sub> | <sub><a href="https://github.com/kprinssu/muse-glimmer-170hx">#53 kprinssu</a></sub> |
| <sub>48GB+</sub> | <sub>Intel Arc Pro B70（​1×）</sub> | <sub>B-​Line GPU 1.4.0（​xe-​serve 系）</sub> | <sub>INT4</sub> | <sub>23.7–​25.3</sub> | <sub>PR 一手实测；​1×B70</sub> | <sub><a href="https://github.com/nxtlvlyt/b-line/pull/52">#34 nxtlvlyt/​b-​li…</a></sub> |
| <sub>48GB+</sub> | <sub>2× Intel Arc Pro B70（​SYCL/​Level-​Zero）</sub> | <sub>muse-​glimmer-​intel-​serve（​oracle-​first）</sub> | <sub>BF16 +​ Q8 DFlash-​2 assistant</sub> | <sub>18.37 纯 BF16；​DFlash code 98 /​ list 157 /​ story 22</sub> | <sub>12 项测试全过；​BF16 为 2×B70；​Q8 drafter</sub> | <sub><a href="https://github.com/mjsabby/muse-glimmer-intel-serve">#52 mjsabby</a></sub> |
| <sub>48GB+</sub> | <sub>1× /​ 2× DGX Spark GB10（​TP1/​TP2）</sub> | <sub>PlusTen-​AI GB10 专用内核</sub> | <sub>NVFP4（​W4A4，​GB10 专用核）</sub> | <sub>TP2 code 80.4 /​ JSON 84.3；​TP1 code 47.2（​1 agent）</sub> | <sub>TP2 4 并发 JSON 310.9 聚合（​非单流）</sub> | <sub><a href="https://github.com/PlusTen-AI/Muse-Glimmer-1.5-TP1-2">#45 PlusTen-​AI</a></sub> |
| <sub>48GB+</sub> | <sub>NVIDIA Blackwell RTX PRO 6000 96GB…</sub> | <sub>NVIDIA Hyperflare（​Rust helios）​native B…</sub> | <sub>EXL3 3.0–​5.0 bpw +​ DFlash-​2 QAT W4A1…</sub> | <sub>—（​README 给配置档位与收据，​未在首页列速度）</sub> | <sub>⚠ 每个数字带 receipt；​4.0bpw 32GB 档 256K ctx /​ 8 并发；​16GB 档 3.0bpw 128K</sub> | <sub><a href="https://github.com/aktor-lab/Muse-Glimmer-1.5-30B-Hyperflare">#32 aktor-​lab</a></sub> |
| <sub>统一内存</sub> | <sub>Apple Mac Studio M5 Ultra…</sub> | <sub>glimmer_​metal v1.7.0…</sub> | <sub>Blackfrost DERISKED Muse Glimmer 1.5…</sub> | <sub>537.7 tok/​s–​556.7 C1 代码编辑（​389.96 代码续写；​C4 806.37 /​ 201.6 每流）</sub> | <sub>⚠ ⚠ Blackfrost-​DERISKED 去审查衍生；​100% lossless DFlash-​2…</sub> | <sub><a href="https://github.com/artik777/Muse-Glimmer-1.5-30B-Mac-Studio-M5-Ultra">#159 artik777</a></sub> |
| <sub>统一内存</sub> | <sub>Apple Mac Studio 256GB（​Tessera EXLR8 k4）</sub> | <sub>Tessera /​ tesserax 0.8.26</sub> | <sub>EXLR8 k4 5.16bpw +​ BF16 KV</sub> | <sub>296.0 tok/​s 1 session（​8 sessions 430.7 为聚合）</sub> | <sub>QuantMark fidelity 99.1%（​code 99.4%）</sub> | <sub><a href="https://github.com/bertholomus/muse-glimmer-1.5-30b-exlr8-tessera">#183 bertholomus/​m…</a></sub> |
| <sub>统一内存</sub> | <sub>NVIDIA DGX Spark GB10 128GB（​BARE v0.10.0…</sub> | <sub>BARE v0.10.0 /​ v0.11.1（​零 Python 裸机）</sub> | <sub>官方 NVFP4 +​ 多通道 DFlash-​2（​M=​64 宽树验证）</sub> | <sub>copy/​edit 272.0；​agentic Rust debug 91.2；​prose 71.3</sub> | <sub>FAST 模式（​co-​drafter off）​；​M=​32 -​-​nvfp4-​kv；​8,192 held-​out logit 位一致</sub> | <sub><a href="https://github.com/thefullctx/muse-glimmer-1.5-30b-bare-dgx-spark">#109 thefullctx</a></sub> |
| <sub>统一内存</sub> | <sub>NVIDIA DGX Spark GB10 128GB（​BARE v0.10.0）</sub> | <sub>BARE v0.10.0</sub> | <sub>官方 NVFP4</sub> | <sub>272.0 tok/​s peak（​copy/​edit；​91.2 code agentic Rust；​71.3 prose）</sub> | <sub>—</sub> | <sub><a href="https://github.com/thefullctx/bare-engine">#172 thefullctx/​ba…</a></sub> |
| <sub>统一内存</sub> | <sub>Apple M5 Max 40-​Core GPU 128GB…</sub> | <sub>muse-​metal（​C+​+​20/​Obj-​C+​+​ Metal 4 +​ NAX…</sub> | <sub>Meta QAD Q4_​G256 无损重打包…</sub> | <sub>188.1 tok/​s 31 题均值（​峰 302.0；​48K 112.8；​stock llama.cpp 28.4）</sub> | <sub>6.62× 解码 /​ 5.44× wall time vs llama.cpp；​48K 热 TTFT 152.8 ms（​4.01×）​…</sub> | <sub><a href="https://github.com/taharafiq/muse-metal">#161 taharafiq</a></sub> |
| <sub>统一内存</sub> | <sub>Apple M5 Pro 20-​core GPU 64GB…</sub> | <sub>PolyStrata (Metal)</sub> | <sub>UD-​Q4_​K_​XL</sub> | <sub>175.1 tok/​s solo_​600（​39.7 solo_​4k；​Apple10 Tree16 54.9 @4k）</sub> | <sub>0.00 MiB swap</sub> | <sub><a href="https://github.com/simplexai-labs/PolyStrata">#173 simplexai-​lab…</a></sub> |
| <sub>统一内存</sub> | <sub>NVIDIA DRIVE Thor（​sm_​110a，​64 GiB 统一内存，​NVFP4）</sub> | <sub>pico-​thor v0.14.0（​纯 CUDA C+​+​20 /​ PTX）</sub> | <sub>官方 NVFP4（​W4A16 Attn…</sub> | <sub>Agent 165.2 /​ JSON 111.45 /​ 深度推理 79.63 /​ 代码 53.33–​63.30 /​ 散文 38.17</sub> | <sub>贪心 100% 逐位一致；​41.10 /​ 48.57 GiB 峰值</sub> | <sub><a href="https://github.com/tu95/pico-thor">#141 tu95</a></sub> |
| <sub>统一内存</sub> | <sub>Apple M5 Ultra（​512GB，​Metal 4）</sub> | <sub>自写 EXL3/​NAX kernels…</sub> | <sub>EXL3 4.0/​3.5/​3.0/​2.5 bpw +​ Q4 NAX DF…</sub> | <sub>4.0 bpw spec avg 177.6 /​ 结构化 344.1；​2.5 bpw 15.94 GiB plain 50.5…</sub> | <sub>⚠ 10/​10 logic、​49/​50 GSM8K、​6/​6 vision、​18/​18 structured、​0/​64 投机不一致</sub> | <sub><a href="https://github.com/cantkow/muse-glimmer-15-30b-exl3-m5-ultra">#29 cantkow</a></sub> |
| <sub>统一内存</sub> | <sub>Apple M5 Max 40-​core GPU 64GB…</sub> | <sub>Splax v2.1.0（​incoai/​splash v1.9.0 分支…</sub> | <sub>Meta INT4-​Q4_​K GGUF +​ DFlash-​2…</sub> | <sub>146.8–​161.3 EN coding /​ 184.1 structured /​ 101.8 T=​1.0 /​ 82.0 prose…</sub> | <sub>vs Meta 官方 M5 Max 2.64–​2.90×（​短）​/​ 2.84×（​8K）​；​69K needle 100% exact…</sub> | <sub><a href="https://github.com/rioq0w0p/splax">#67 rioq0w0p/​spla…</a></sub> |
| <sub>统一内存</sub> | <sub>NVIDIA DGX Spark GB10（​Tessera EXLR8 k3）</sub> | <sub>Tessera /​ tesserax 0.8.26</sub> | <sub>EXLR8 k3 4.26bpw +​ FP8 KV</sub> | <sub>140.4 tok/​s 1 session（​8 sessions 260.0 为聚合）</sub> | <sub>QuantMark fidelity 96.4%（​code 97.7%）</sub> | <sub><a href="https://github.com/bertholomus/muse-glimmer-1.5-30b-exlr8-tessera">#182 bertholomus/​m…</a></sub> |
| <sub>统一内存</sub> | <sub>NVIDIA DRIVE Thor（​sm_​110a，​64 GiB 统一内存…</sub> | <sub>pico-​thor v0.14.0（​纯 CUDA C+​+​20 /​ PTX）</sub> | <sub>Coder393-​EfficientThink…</sub> | <sub>Agent 95.52 /​ JSON 72.56 /​ 代码 42.47 /​ 散文 29.21 /​ 4 路 143.5</sub> | <sub>⚠ ⚠ 社区微调 Coder393-​EfficientThink（​Merkyor）​+​ 官方 DF2；​贪心逐位一致</sub> | <sub><a href="https://github.com/tu95/pico-thor">#142 tu95</a></sub> |
| <sub>统一内存</sub> | <sub>NVIDIA DGX Spark GB10（​121.6 GiB 统一内存，​arm64）</sub> | <sub>vLLM 0.36 nightly（​Humming W4A16/​W4A4 +​…</sub> | <sub>Meta NVFP4 QAT（​17.4 GB）​+​ DFlash-​2…</sub> | <sub>C1 code 76.7 /​ prose 54.5 /​ reasoning 80.4 tok/​s…</sub> | <sub>C64 聚合 code 1,273.4 /​ prose 762.9；​64 并发 0 错误；​4/​4 针（​最大 KV 档）</sub> | <sub><a href="https://github.com/tonyd2wild/Muse-Glimmer-1.5-30B-NVFP4-DGX-Spark">#17 tonyd2wild</a></sub> |
| <sub>统一内存</sub> | <sub>NVIDIA DGX Spark GB10（​TandemEngine EXL3 3.25…</sub> | <sub>TandemEngine v0.26.0</sub> | <sub>TandemLLM EXL3 3.25-​H5</sub> | <sub>73.0 tok/​s C=​1（​126.7 math）</sub> | <sub>PPL 6.7228 ·​ KL 0.0444 ·​ Top-​1 92.23%</sub> | <sub><a href="https://github.com/TandemLLM/TandemEngine">#180 TandemLLM/​Tan…</a></sub> |
| <sub>统一内存</sub> | <sub>Apple M5 Max（​Pulsar 1.4.0）</sub> | <sub>Pulsar 1.4.0 +​ DFlash2 draft</sub> | <sub>4-​bit（​MLX，​text）</sub> | <sub>chat 72–​121 /​ code edits 145–​156（​Meta 官方 50–​55.6 对照）</sub> | <sub>2026-​12-​19 新增；​与 Meta 官方同卡对照</sub> | <sub><a href="https://github.com/loopai-hq/pulsar">#59 loopai-​hq/​pul…</a></sub> |
| <sub>统一内存</sub> | <sub>NVIDIA DGX Spark GB10 128GB…</sub> | <sub>PolyStrata 0-​env</sub> | <sub>0-​env linux-​uma（​默认混合）</sub> | <sub>62.8 tok/​s（​0-​env linux-​uma）</sub> | <sub>4.15× 读取 /​ +​11.0% 写入 vs AUTOTUNE=​0</sub> | <sub><a href="https://github.com/simplexai-labs/PolyStrata">#174 simplexai-​lab…</a></sub> |
| <sub>统一内存</sub> | <sub>NVIDIA DGX Spark GB10（​128 GB 统一内存…</sub> | <sub>REXL3 /​ TensorFold 双模型共驻</sub> | <sub>Muse Glimmer 1.5 30B（​REXL3 共驻）</sub> | <sub>58.1 tok/​s 双模型同时在位（​60K 冷 +​ LFM3 加载时 36.9）</sub> | <sub>1/​1 召回；​单端口双模型共驻，​无需切换权重</sub> | <sub><a href="https://github.com/vcruz305/TWOMODELS-ONESPARK-Muse-Glimmer-1.5-and-LFM3-REXL3">#158 vcruz305</a></sub> |
| <sub>统一内存</sub> | <sub>Apple M5 Pro 48GB（​MacBook Pro，​20 核 GPU）</sub> | <sub>Splash +​ DFlash 2 drafter（​12 并发）</sub> | <sub>官方 INT4-​Q4_​K GGUF +​ 官方 BF16 DFlash 2…</sub> | <sub>单流 prose 54.8 /​ code 78.7；​4 流聚合 140.6 /​ 192.8；​12 流聚合 232.7 /​ 264.6</sub> | <sub>36 GiB 内存预算；​KV 池 2,445,216 int8 tokens；​视觉开启</sub> | <sub><a href="https://github.com/vikesh-c/Muse-Glimmer-1.5-Splash-MacOS">#80 vikesh-​c</a></sub> |
| <sub>统一内存</sub> | <sub>NVIDIA DGX Spark GB10（​TandemEngine EXL3 4.00…</sub> | <sub>TandemEngine v0.26.0</sub> | <sub>TandemLLM EXL3 4.00-​H6</sub> | <sub>54.6 tok/​s C=​1（​83.7 math）</sub> | <sub>PPL 6.5944 ·​ KL 0.0212 ·​ Top-​1 94.82%（​最接近 BF16）</sub> | <sub><a href="https://github.com/TandemLLM/TandemEngine">#181 TandemLLM/​Tan…</a></sub> |
| <sub>统一内存</sub> | <sub>Apple M5 Max 128GB（​MIT-​CBA-​Glimmer15-​Blood）</sub> | <sub>Blood 0.0.22+​（​1.4 MB 原生 Blood +​ Apple…</sub> | <sub>Meta 官方 INT4 GGUF +​ 256K paged INT4…</sub> | <sub>50.6 纯解码 /​ 48.1 端到端（​stock muse-​inference 30.9，​1.64×）​；​128 贪婪 46.39</sub> | <sub>128/​128 bit-​exact 贪婪投机一致；​11.88 GiB 可在 16GB Mac 运行；​8 客户端连续批处理</sub> | <sub><a href="https://github.com/ricfulop/MIT-CBA-Glimmer15-Blood">#120 ricfulop</a></sub> |
| <sub>统一内存</sub> | <sub>AMD Strix Halo 96GiB（​Ryzen AI Max+​ 395…</sub> | <sub>llama.cpp patched Vulkan…</sub> | <sub>Q4_​K GGUF（​14.60 GiB）​+​ q8_​0 KV</sub> | <sub>12 任务 French bench 47.1 t/​s；​裸 tg128 34.0…</sub> | <sub>⚠ n=​6 甜点，​n=​9 遇 Vulkan GEMM cliff；​服务器 4 prompt 41.40 tok/​s 聚合</sub> | <sub><a href="https://github.com/iamsupersocks/strix-halo-llm-bench">#24 iamsupersocks</a></sub> |
| <sub>统一内存</sub> | <sub>Apple M5 Max（​官方）</sub> | <sub>Meta muse-​inference…</sub> | <sub>INT4 QAT（​Apple Neural Accelerator）</sub> | <sub>55.6 /​ 54.8 /​ 50.0 /​ 50.0 /​ 49.8 /​ 45.8</sub> | <sub>M5 Max 每步验证 8 token（​1 anchor +​ 7 drafted）​，​其他设备 16</sub> | <sub><a href="https://research.meta.ai/blog/muse-glimmer-1-5">#5 Meta 官方博客</a></sub> |
| <sub>统一内存</sub> | <sub>Apple M4 Pro 24GB（​strata-​muse GSQ-​RCO-​IQ3_​S）</sub> | <sub>strata-​muse（​Strata Metal…</sub> | <sub>ISTA GSQ-​RCO-​IQ3_​S…</sub> | <sub>43.1（​0K，​-​-​spec 7）​/​ 4K 26.0 /​ 32K 20.2</sub> | <sub>同 quant llama.cpp b13368 41.0（​4K T1 35.5）​…</sub> | <sub><a href="https://github.com/RiccardoTOTI/strata-metal">#126 RiccardoTOTI</a></sub> |
| <sub>统一内存</sub> | <sub>Apple M5 Pro（​512K 上下文，​muse-​inference）</sub> | <sub>muse-​inference（​ExecuTorch +​ Helion…</sub> | <sub>ExecuTorch 4-​bit（​Meta 官方）​+​ 功率感知调优</sub> | <sub>server decode 41.9（​stock 39.8，​+​5.1%）</sub> | <sub>171 条实测请求；​分组注意力使 13 全局层验证 47.8→34.9 ms；​均衡/​冷却模式降功耗 28%/​41%</sub> | <sub><a href="https://github.com/dyl-joseph/muse-inference-m5">#114 dyl-​joseph</a></sub> |
| <sub>统一内存</sub> | <sub>AMD Gorgon Halo Radeon 8065S…</sub> | <sub>llama.cpp b13489 Vulkan（​Wide16 原型）</sub> | <sub>官方 INT4 Q4_​K +​ DFlash-​2…</sub> | <sub>Code 41.7→62.1（​draft-​n-​max 3→7）​/​ Reasoning 36.7→48.6 /​ Prose 23–​34</sub> | <sub>探索性单轮（​非正式基准）​；​≥8 drafts 退化到 22–​33；​11 drafts 在 12 新提示上 +​16% tok/​s</sub> | <sub><a href="https://github.com/cazlo/muse-glimmer-strix-halo-go-faster">#137 cazlo</a></sub> |
| <sub>统一内存</sub> | <sub>AMD RDNA3（​gfx1100 /​ 8060S iGPU…</sub> | <sub>llama.cpp Vulkan patches…</sub> | <sub>Q4_​K GGUF（​15.686 GB）</sub> | <sub>plain tg128 41.0 tok/​s；​DFlash2 warm 90.5（​n_​max 12）​；​8060S iGPU 14.4</sub> | <sub>⚠ ROCm HIP：​pp512 979.7 /​ pp2048 994.2、​tg128 38.5、​DFlash2 92.8…</sub> | <sub><a href="https://github.com/FeliksMaks/MuseGlimmer-AMD">#23 FeliksMaks</a></sub> |
| <sub>统一内存</sub> | <sub>NVIDIA DGX Spark GB10（​121.6GiB，​arm64…</sub> | <sub>SGLang day-​0 PR #59492 +​ cuDNN FP4 +​ D…</sub> | <sub>Meta NVFP4 QAT +​ DFlash-​2</sub> | <sub>SGLang 单请求 38–​40 tok/​s；​4 并发 117–​138；​llama.cpp INT4 备选 ~13 plain</sub> | <sub>工具调用/​视觉/​agent loop 实测；​输出不变</sub> | <sub><a href="https://github.com/dedene/Muse-Glimmer-1.5-30B-DGX-Spark">#27 dedene</a></sub> |
| <sub>统一内存</sub> | <sub>Apple M5 Max 128GB（​NukeTorch Glimmer Edition…</sub> | <sub>NukeTorch（​C+​+​ /​ Metal 自研引擎）</sub> | <sub>官方 INT4（​原权重未改动）</sub> | <sub>40 项编码任务均值 177.3（​区间 128–​275；​同表 144.6 /​ 99.2 /​ 78.9）</sub> | <sub>OpenAI /​ Anthropic API 兼容；​仅使用 Meta 官方权重</sub> | <sub><a href="https://github.com/NukeTorch/Muse-Glimmer-1.5-30B-INT4">#104 NukeTorch</a></sub> |
| <sub>统一内存</sub> | <sub>Apple M5 Max 64GB（​NukeTorch Glimmer Edition…</sub> | <sub>NukeTorch（​C+​+​ /​ Metal 自研引擎，​40 任务 ×3 轮）</sub> | <sub>NukeTorch 自研 4-​bit（​由 Meta 16-​bit 转换）</sub> | <sub>40 项编码任务均值 188.0（​135–​264；​同表 145.8 /​ 108.2 /​ 76.3）​；​M4 Max 95.2</sub> | <sub>thinking on，​temperature 1.0；​M4/​M5 Mac，​32GB 起</sub> | <sub><a href="https://github.com/NukeTorch/Muse-Glimmer-1.5-30B-4bit">#119 NukeTorch</a></sub> |
| <sub>统一内存</sub> | <sub>2× NVIDIA DGX Spark GB10…</sub> | <sub>llama.cpp TP2（​layer split）</sub> | <sub>Meta INT4 Q4_​K（​~14.59 GiB）​+​ DFlash-​2</sub> | <sub>TP2+​DFlash2 code 68.9–​146.0 /​ reasoning 76.4–​93.1…</sub> | <sub>每卡权重 7.65 GiB；​8K 8 并发 64.1 tok/​s</sub> | <sub><a href="https://github.com/floriandewes/Muse-Glimmer-1.5-30B-2DGX-Sparks">#26 floriandewes</a></sub> |
| <sub>统一内存</sub> | <sub>Apple M5 Max 128GB（​自研 Metal 4 单模型服务器）</sub> | <sub>自研 Metal 4 引擎（​不链接 llama.cpp/​ggml）</sub> | <sub>GGUF UD-​Q4_​K_​XL /​ Q8_​0…</sub> | <sub>带 DFlash drafter 38–​156（​代码）​；​无 drafter 17–​30（​Q8_​0 17 /​ UD-​Q4_​K_​XL 30…</sub> | <sub>M5 Max 2026-​12-​19 chat API 实测（​reasoning_​effort=​low）​；​三档 GGUF；​无质量评测</sub> | <sub><a href="https://github.com/timtaranov/muse-glimmer-1.5-30B-metal">#74 timtaranov/​mu…</a></sub> |
| <sub>统一内存</sub> | <sub>NVIDIA DGX Spark GB10（​sm_​121a）​/​ RTX 5090…</sub> | <sub>PorkiPi /​ obliterated-​dflash2-​qat…</sub> | <sub>OBLITERATED Muse Glimmer +​ 1.84 GiB…</sub> | <sub>33.02 tok/​s 20 题均值（​+​15.64%；​agentic 编码 51.38 /​ 峰 59.37；​tg512 104.00）</sub> | <sub>⚠ ⚠ OBLITERATUS 去审查衍生；​全 202,048 词表 KL 约束 +​ 差分 LR/​FP32 EMA…</sub> | <sub><a href="https://github.com/ishtihoss/obliterated-dflash2-qat">#157 ishtihoss</a></sub> |
| <sub>统一内存</sub> | <sub>AMD Strix Halo（​gfx1151，​128GB 统一内存）</sub> | <sub>Gufo +​ GGML ROCm extension</sub> | <sub>Q4_​K GGUF +​ Gufo extension</sub> | <sub>code 15.2 → 87.3、​math 15.2 → 88.8、​prose 15.2 → 26.0 tok/​s（​DFlash2 前后）</sub> | <sub>⚠ Gufo 引擎扩展</sub> | <sub><a href="https://github.com/franzmoca/muse-glimmer-gufo-extension">#25 franzmoca</a></sub> |
| <sub>统一内存</sub> | <sub>AMD Ryzen AI 9 H365 +​ Radeon 880M 核显…</sub> | <sub>llama.cpp Vulkan iGPU…</sub> | <sub>官方 INT4-​Q4_​K +​ g3ortega abliteration…</sub> | <sub>25.65 tok/​s tool-​calling（​长上下文 23.42，​coding 12.29；​无草稿约 2.7）</sub> | <sub>⚠ DFlash 接受率 87.83% /​ 87.24% /​ 64.95%；​⚠ g3ortega 去审查 LoRA 衍生权重…</sub> | <sub><a href="https://github.com/moyanshuai/muse-glimmer-1.5-30b-igpu-windows">#146 moyanshuai</a></sub> |
| <sub>统一内存</sub> | <sub>Apple M2 Pro 16GB（​200 GB/​s…</sub> | <sub>oMLX +​ oQe WLS MLX +​ MLX DFlash-​2 draf…</sub> | <sub>oQe WLS MLX（​imatrix-​weighted 2/​3-​bit…</sub> | <sub>tool call 34.0、​reasoning 29.7、​math 27.4、​Python code 22.1 tok/​s…</sub> | <sub>⚠ tool/​math/​code 功能测试 PASS；​oQe 10.8G PPL 8.40 vs Q8_​0 7.77…</sub> | <sub><a href="https://github.com/VibeCodyH/glimmer15-16gb-mac">#21 VibeCodyH</a></sub> |
| <sub>统一内存</sub> | <sub>AMD Strix Halo 128GB（​GMKtec EVO-​X2…</sub> | <sub>llama.cpp HIP /​ Vulkan（​DFlash-​2 长度 4）</sub> | <sub>官方 INT4 Q4_​K（​15.7GB）​+​ DFlash-​2</sub> | <sub>21.8 HIP /​ 23.1 Vulkan（​带草稿）​；​无草稿 13.2；​32K 20.8 /​ 512K 14.4</sub> | <sub>200 ShareGPT prompt，​T1.0/​top_​p 0.95/​top_​k 64…</sub> | <sub><a href="https://github.com/nabe2030/muse-glimmer-1.5-ryzen-ai-max-395">#136 nabe2030</a></sub> |
| <sub>统一内存</sub> | <sub>Apple M4 Max（​mlx-​vlm，​oQ5e 5-​bit 混精）</sub> | <sub>mlx-​vlm（​Neywa-​Labs build…</sub> | <sub>mogra-​ai oQ5e（​~5-​bit mixed-​precision…</sub> | <sub>text 19.74 /​ image 19.24 /​ JSON 18.88 tok/​s（​generation_​tps）</sub> | <sub>smoke：​text/​image/​JSON 输出通过；​oQ6e 对照 text 7.04（​重跑 JSON）​；​结果在 results/</sub> | <sub><a href="https://github.com/bhargavms/muse-glimmer-mlx">#71 bhargavms/​mus…</a></sub> |
| <sub>统一内存</sub> | <sub>Apple 16GB Mac（​IsoPhysics IQ2_​M +​ Squeeze-​Q2…</sub> | <sub>llama.cpp v2.0 IsoPhysics</sub> | <sub>abliterated IQ2_​M +​ DFlash-​2 Squeeze…</sub> | <sub>18.67 tok/​s coding（​24.88 peak；​25.58–​28.79 JSON/​tools）</sub> | <sub>⚠ 去审查 KLD 0.0090；​WT2 PPL 7.1032 ± 0.1785</sub> | <sub><a href="https://github.com/lucky0612/muse-glimmer-1.5-16gb-mac">#177 lucky0612/​mus…</a></sub> |
| <sub>统一内存</sub> | <sub>Apple M5 Pro Mac mini 64GB…</sub> | <sub>llama.cpp 4-​bit（​作者实测，​temp 0…</sub> | <sub>llama.cpp 4-​bit INT4 Q4_​K…</sub> | <sub>18.23 tok/​s@512 /​ 12.80 tok/​s@128K；​DFlash2 视觉核查 71.85（​56/​75 draft 接受）</sub> | <sub>Fixed Quality Suite v1 50/​50（​math 20/​20、​code 10/​10、​IF 10/​10、​tool 5/​5…</sub> | <sub><a href="https://huggingface.co/datasets/pratikgx/muse-glimmer-15-30b-m5-pro-mac-mini-bench">#6 pratikgx</a></sub> |
| <sub>统一内存</sub> | <sub>Apple Mac（​oMLX pinned build）</sub> | <sub>avifenesh glimmer15-​mac-​recipe…</sub> | <sub>4-​bit</sub> | <sub>中位 17.4 tok/​s（​5 轮 session）</sub> | <sub>64K 冷/​热对比；​pinned 构建版本见 README</sub> | <sub><a href="https://github.com/avifenesh/glimmer15-mac-recipe">#58 avifenesh</a></sub> |
| <sub>统一内存</sub> | <sub>Apple M5 Pro Mac mini 64GB（​MLX 4-​bit）</sub> | <sub>MLX 4-​bit（​同作者三构建横评）</sub> | <sub>MLX 4-​bit（​Meta QAD INT4）</sub> | <sub>14.97 tok/​s@512 /​ 12.07 tok/​s@128K</sub> | <sub>Fixed Quality Suite v1 50/​50（​与 llama.cpp/​8-​bit 同为满分）</sub> | <sub><a href="https://huggingface.co/datasets/pratikgx/muse-glimmer-15-30b-m5-pro-mac-mini-bench">#7 pratikgx</a></sub> |
| <sub>统一内存</sub> | <sub>Apple M1 Pro（​Apple Silicon，​Metal 4.0…</sub> | <sub>pewter（​Rust +​ 直连 Apple Metal…</sub> | <sub>Unsloth UD-​Q4_​K_​XL GGUF…</sub> | <sub>14.09 tok/​s 3 域均值（​14.72 cool；​math 18.49；​-​-​glimmer-​low-​ram 6.87）</sub> | <sub>低内存 NVMe 流式 11.05 GB Metal /​ 0.90 GB Phys…</sub> | <sub><a href="https://github.com/dchuk/pewter">#150 dchuk</a></sub> |
| <sub>统一内存</sub> | <sub>Apple M1 Mac mini 16GB</sub> | <sub>MLX +​ 自写 Metal kernels +​ DFlash-​2</sub> | <sub>选择性 EXL3：​12 层 4-​bit +​ 40 层 3-​bit…</sub> | <sub>13 短提示三遍 10.21 tok/​s；​DFlash2 10.51（​基线 4.56）​…</sub> | <sub>⚠ DFlash2 与基线 token 序列完全一致（​5 提示）</sub> | <sub><a href="https://github.com/atbender/glimmer-1.5-16gb-mac">#22 atbender</a></sub> |
| <sub>统一内存</sub> | <sub>Apple M5 Pro Mac mini 64GB（​MLX 8-​bit）</sub> | <sub>MLX 8-​bit（​同作者三构建横评）</sub> | <sub>MLX 8-​bit oQ8e（​~8.98 bpw，​社区重打包）</sub> | <sub>9.83 tok/​s@512 /​ 8.61 tok/​s@128K（​预热更慢，​但 prefill 最快）</sub> | <sub>⚠ Fixed Quality Suite v1 50/​50；​8-​bit 未带来质量提升</sub> | <sub><a href="https://huggingface.co/datasets/pratikgx/muse-glimmer-15-30b-m5-pro-mac-mini-bench">#8 pratikgx</a></sub> |
| <sub>统一内存</sub> | <sub>NVIDIA Jetson AGX Orin 64GB…</sub> | <sub>orinfer (sm_​87)</sub> | <sub>UD-​Q4_​K_​XL +​ DFlash2 (block 16)</sub> | <sub>8.23 tok/​s plain greedy（​DFlash2 17.61 repo-​code；​高接受提示 70.71）</sub> | <sub>Greedy spec=​=​plain 64/​64；​logits KLD 4e-​5..5e-​4</sub> | <sub><a href="https://github.com/ampliq-dev/orinfer">#194 ampli q-​dev/​o…</a></sub> |
| <sub>统一内存</sub> | <sub>Apple M5 Ultra 96GB（​64 核 GPU，​macOS 27.2）</sub> | <sub>ExecuTorch a1430ab +​ Helion 核…</sub> | <sub>INT4 QAD /​ Q8_​0</sub> | <sub>INT4 Helion 67.2 @32k（​vs 无核 41.1）​；​Q8_​0 78.9 @32k</sub> | <sub>12/​12 coding 正确；​峰值 RAM INT4 17.9GB vs Q8_​0 36.3GB</sub> | <sub><a href="https://github.com/pytorch/executorch/issues/27085">#48 pytorch/​execu…</a></sub> |
| <sub>统一内存</sub> | <sub>NVIDIA DGX Spark GB10 128GB（​单台，​TensorFold）</sub> | <sub>TensorFold（​Zig 0.17 sm_​121）​+​ NVFP4 CUD…</sub> | <sub>官方 ModelOpt NVFP4 +​ 官方 DFlash-​2…</sub> | <sub>C1 52.9 /​ C2 49.8 每流（​聚合 88.9）​/​ C4 42.9 每流（​聚合 153.9）​prose</sub> | <sub>SparkDash prose 基准（​temp 1，​thinking on）​；​TTFT 4K 976 ms；​未附质量评测</sub> | <sub><a href="https://github.com/MiaAI-Lab/Muse-Glimmer-1.5-DGX-Spark">#77 MiaAI-​Lab</a></sub> |
| <sub>统一内存</sub> | <sub>NVIDIA DGX Spark GB10 128GB（​SGLang 调优）</sub> | <sub>SGLang +​ DFlash-​2（​1M 上下文调优）</sub> | <sub>官方 NVFP4 +​ 官方 DFlash-​2（​BF16 KV）</sub> | <sub>C1 coding 49.7（​每流中位 50.8，​TTFT 243 ms）​；​C4 164.4；​C8 聚合 300.0（​每流 45.1）</sub> | <sub>0 错误；​needle PASS；​空闲 CPU ~1.9%；​最低可用统一 RAM 21.1 GiB</sub> | <sub><a href="https://github.com/AdrianBinDC/Muse-Glimmer-1.5-30B-NVFP4-SGLang-DGX-Spark">#91 AdrianBinDC</a></sub> |
| <sub>统一内存</sub> | <sub>Apple M4 Pro 24GB（​strata-​muse UD-​IQ3_​M）</sub> | <sub>strata-​muse（​Strata Metal…</sub> | <sub>Unsloth UD-​IQ3_​M（​12GB）​+​ DFlash-​2 INT…</sub> | <sub>0K 36.5 /​ 4K 25.1 /​ 32K 20.2（​DFlash-​2 -​-​spec 7）​；​-​-​spec 0 为 13.1</sub> | <sub>同卡 llama.cpp b13368（​0K n_​max=​6）​30.2–​34.4…</sub> | <sub><a href="https://github.com/RiccardoTOTI/strata-metal">#125 RiccardoTOTI</a></sub> |
| <sub>服务器</sub> | <sub>NVIDIA DGX Spark GB10 128GB（​sm_​121，​SLOTS=​4）</sub> | <sub>rexl3-​serve（​REXL3 SAGE EXL3 引擎…</sub> | <sub>SAGE-​REXL3 4.38 bpw +​ DFlash-​2 4.00…</sub> | <sub>160.23 单流（​wall 157.62）​；​C=​2 greedy 73.48 /​ C=​4 129.12…</sub> | <sub>SixCat v0.9.0 challenge-​v2 64K：​80.83%（​97/​120）​、​0 幻觉…</sub> | <sub><a href="https://github.com/vcruz305/Meta-Muse-Glimmer-1.5-SAGE-REXL3-recipe">#68 vcruz305 SAGE…</a></sub> |
| <sub>服务器</sub> | <sub>NVIDIA A100（​官方）</sub> | <sub>Meta muse-​inference（​blog 官方表）</sub> | <sub>INT4/​NVFP4 QAT</sub> | <sub>218.8 /​ 216.7 /​ 212.3 /​ 202.1 /​ 175.3 /​ 114.9</sub> | <sub>数据中心参考</sub> | <sub><a href="https://research.meta.ai/blog/muse-glimmer-1-5">#3 Meta 官方博客</a></sub> |
| <sub>服务器</sub> | <sub>AMD MI300X（​官方，​AMD 桌面代理）</sub> | <sub>Meta muse-​inference（​blog 官方表）</sub> | <sub>INT4/​NVFP4 QAT</sub> | <sub>160.0 /​ 159.8 /​ 144.3 /​ 134.7 /​ 117.8 /​ 81.1</sub> | <sub>官方注明 MI300X 作为 AMD 桌面 GPU 代理</sub> | <sub><a href="https://research.meta.ai/blog/muse-glimmer-1-5">#4 Meta 官方博客</a></sub> |
| <sub>服务器</sub> | <sub>Google Colab TPU v6e-​1（​Trillium，​31.24GiB）</sub> | <sub>trillengine（​Maya+​Basalt+​vLLM-​TPU 综合）</sub> | <sub>INT4（​100% all-​in-​HBM）</sub> | <sub>64.7 单流（​15.45ms/​tok）​；​Astra Tree M32 521.7 math /​ DFlash M16 506.5 JSON</sub> | <sub>100% 输出一致（​math/​code/​JSON/​explanation）​；​20× vs naive；​⚠ 8,579 聚合不计单流</sub> | <sub><a href="https://github.com/novagwamrtx-hub/trillengine">#51 novagwamrtx-​h…</a></sub> |
| <sub>服务器</sub> | <sub>NVIDIA DGX Spark GB10（​128GB 统一内存，​BF16）</sub> | <sub>vLLM 0.35.0（​BF16 权重）</sub> | <sub>BF16</sub> | <sub>17–​22（​带 drafter）​/​ 4.3（​无 drafter）</sub> | <sub>同 greedy 测试 drafter 4× 提速；​NVFP4 构建在 vLLM 0.35.0 加载失败</sub> | <sub><a href="https://github.com/janaavula/Muse-Glimmer-1.5-DGX-Spark">#44 janaavula</a></sub> |
| <sub>服务器</sub> | <sub>Ascend 950PR 128GB HiBL（​arch35，​1×）</sub> | <sub>SGLang NPUGraph +​ TileLang 核</sub> | <sub>BF16 /​ 在线 MXFP8</sub> | <sub>BF16 27.16 /​ BF16+​DFlash 131.57 /​ MXFP8+​DFlash 258.75（​peak 374.2）</sub> | <sub>GSM8K 10/​10；​greedy parity EXACT；​c=​32 聚合 899.84</sub> | <sub><a href="https://github.com/sgl-project/sglang/issues/59629">#35 sgl-​project/​s…</a></sub> |
| <sub>服务器</sub> | <sub>NVIDIA DGX Spark GB10（​NVFP4 +​ DFlash-​2）</sub> | <sub>vLLM +​ Meta 官方 DFlash-​2 drafter</sub> | <sub>NVFP4 QAT</sub> | <sub>无 drafter 14.7 → DFlash-​2 15 draft 44.7–​45.4（​~3.1×）​；​8 draft 35.7</sub> | <sub>每提示 34（​prose）​–​77（​code）​；​平均接受 2–​4 token/​step；​GB10 带宽 ~273 GB/​s</sub> | <sub><a href="https://github.com/abhishek085/Muse-Glimmer-1.5-30B-DGX-Spark">#60 abhishek085</a></sub> |
| <sub>服务器</sub> | <sub>NVIDIA DGX Spark GB10（​多会话 agent）</sub> | <sub>spark-​muse-​recipe（​ Atlantis 引擎）</sub> | <sub>NVFP4</sub> | <sub>1 会话 53 /​ 4 会话 26–​28 /​ 8 会话 19 each</sub> | <sub>对比 baseline 1 会话 29–​38、​4 会话 17–​18；​8 会话 baseline 不支持（​4 slots）</sub> | <sub><a href="https://github.com/edihasaj/spark-muse-recipe">#61 edihasaj</a></sub> |
| <sub>服务器</sub> | <sub>官方基准（​AA Intelligence Index v5.0.2）</sub> | <sub>Meta 官方评测（​xhigh 推理强度）</sub> | <sub>BF16 原权重</sub> | <sub>—（​质量分）</sub> | <sub>AA 智能指数 34；​DeepSWE v1.1 74.1；​Terminal-​Bench 4.1 34.9…</sub> | <sub><a href="https://huggingface.co/meta-models/Muse-Glimmer-1.5-30B">#13 Meta 官方模型卡</a></sub> |
| <sub>多卡</sub> | <sub>2× RTX 3090 24GB（​NVLink，​240W，​TP2）</sub> | <sub>vLLM PR #75696 +​ glimmer_​q4 插件 +​ Trito…</sub> | <sub>Meta fractional INT4…</sub> | <sub>code 553 tok/​s@C1 /​ 854@C16；​tool 524；​prose 129@C1 /​ 281@C16</sub> | <sub>提示套件 27/​28 通过；​8K–​200K 针 6/​6 命中；​草稿接受 code 66% 中位</sub> | <sub><a href="https://github.com/tonyd2wild/Muse-Glimmer-1.5-30B-vLLM-2x-RTX3090">#9 tonyd2wild</a></sub> |
| <sub>多卡</sub> | <sub>8× NVIDIA DGX Spark GB10…</sub> | <sub>spark-​muse-​glimmer（​8×Spark DP4×TP2…</sub> | <sub>官方 Muse-​Glimmer-​1.5-​30B-​NVFP4 +​ DFla…</sub> | <sub>549.0 tok/​s 单用户代码（​lru_​cache，​98 ms TTFT…</sub> | <sub>1× Spark 基线 77.2 代码 /​ 132.8 峰；​C=​64 代码 4,509.8（​聚合不入单流）​…</sub> | <sub><a href="https://github.com/ericlewis/spark-muse-glimmer">#160 ericlewis</a></sub> |
| <sub>多卡</sub> | <sub>2× RTX 3090 24GB（​NVLink，​TP2，​prefill 档）</sub> | <sub>vLLM PR #75696 +​ glimmer_​q4…</sub> | <sub>Meta fractional INT4 +​ BF16 KV…</sub> | <sub>code 387 tok/​s@C1 /​ 844@C16（​另一路其他流量干扰）</sub> | <sub>针 4/​4（​8K–​100K）​；​长文档单任务最快档</sub> | <sub><a href="https://github.com/tonyd2wild/Muse-Glimmer-1.5-30B-vLLM-2x-RTX3090">#10 tonyd2wild</a></sub> |
| <sub>多卡</sub> | <sub>2× NVIDIA RTX 3090 24GB（​TP2，​Silex）</sub> | <sub>silex（​C+​+​20 /​ CUDA 零依赖引擎）</sub> | <sub>官方 NVFP4 safetensors（​原权重未转换，​无损）</sub> | <sub>coding 325 中位 /​ 438 峰值；​1×3090 为 250（​U4xS8）​/​ 222（​无损 NVFP4）</sub> | <sub>KL 3.0e-​5 vs FP32 参考；​11,889 token /​ 38.7 s；​同仓 Qwen4 458–​491</sub> | <sub><a href="https://github.com/rafaelkupper/silex">#100 rafaelkupper</a></sub> |
| <sub>多卡</sub> | <sub>2× NVIDIA RTX 2080 Ti 22GB…</sub> | <sub>T-​Engine /​ QEngine glimmer…</sub> | <sub>官方 Meta INT4 QAT safetensors…</sub> | <sub>279.5 tok/​s 2 NVLink GPU DFlash-​2（​119.5 单 GPU）​；​非草稿 64.5 /​ 37.3</sub> | <sub>WikiText-​2 PPL 8.1712（​vs GGUF Q4_​K 7.9967 +​2.18%，​Q6_​K 7.8353）​…</sub> | <sub><a href="https://github.com/Adamyno/T-Engine">#165 Adamyno</a></sub> |
| <sub>多卡</sub> | <sub>2× NVIDIA RTX 4070 Ti 12GB（​PCIe 2P2，​vLLM）</sub> | <sub>vLLM +​ FlashInfer PCIe all-​reduce 补丁</sub> | <sub>官方 NVFP4 +​ DFlash-​2…</sub> | <sub>单 agent code 191.2（​stock 50.6）​；​4 并发 494.3 聚合（​单流不入图）</sub> | <sub>双 12GB 卡；​词表表在 CPU 内存构建省 2.5 GiB/​卡；​需 P2P</sub> | <sub><a href="https://github.com/TheMaslowsDilemma/vllm-dual-4070ti">#102 TheMaslowsDil…</a></sub> |
| <sub>多卡</sub> | <sub>2× NVIDIA RTX 3080 20GB（​PYNCCL 卡间通信）</sub> | <sub>vLLM TP2（​NVFP4 调优）</sub> | <sub>官方 NVFP4</sub> | <sub>145 tok/​s 多轮对话实际平均（​总输出吞吐 86.30–​253.39 区间）</sub> | <sub>PYNCCL 卡间通信；​单卡 20GB ×2 实测</sub> | <sub><a href="https://github.com/ackerx/vllm-tp2-muse-glimmer-3080_20gx2">#154 ackerx</a></sub> |
| <sub>多卡</sub> | <sub>2× NVIDIA RTX 2080 Ti 22GB（​NVLink NV2，​SM75）</sub> | <sub>SGLang v1.0.1（​SM75 W8A16 CUDA WMMA +​ 图…</sub> | <sub>Q8_​0 GGUF +​ Q8 草稿 +​ 自研 Q8 KV +​ DFlas…</sub> | <sub>code/​JSON 高接受场景最高 96（​非投机基线 ~30）</sub> | <sub>1.8B ViT-​G/​14 视觉塔常驻 CPU 内存 0 显存；​turing_​unlock 解锁 FP16 Tensor Core</sub> | <sub><a href="https://github.com/guanlan2/sglang-muse-glimmer-2080ti-dflash">#107 guanlan2</a></sub> |
| <sub>多卡</sub> | <sub>2× RTX 3090 24GB（​NVLink，​layer split）</sub> | <sub>llama.cpp master a4e65a86 +​ PR #35153…</sub> | <sub>Meta INT4 QAT Q4_​K GGUF…</sub> | <sub>tool 259/​260 ·​ code 231/​215 ·​ reasoning 189 ·​ prose 88 tok/​s…</sub> | <sub>80K 针命中；​视觉 OCR→JSON/​形状计数/​多图、​并行/​嵌套工具调用通过</sub> | <sub><a href="https://github.com/tonyd2wild/Muse-Glimmer-1.5-30B-2x-RTX3090">#11 tonyd2wild ll…</a></sub> |
| <sub>多卡</sub> | <sub>2× NVIDIA Tesla T4 16GB…</sub> | <sub>llama.cpp 补丁（​Turing mmq-​few.cu +​ DFlas…</sub> | <sub>IQ4_​XS +​ DFlash-​2（​CUDA Graphs 关闭）</sub> | <sub>60s 热稳定 97.8（​code 76.7 /​ json 146.6 /​ math 92.3）​；​预热 101.8…</sub> | <sub>76°C 热稳定；​每卡 12.6 GiB；​禁用 DFlash-​2 CUDA Graphs（​接受率 87.7→55.5）</sub> | <sub><a href="https://github.com/noobed-max/llama-cpp-t4-glimmer">#99 noobed-​max</a></sub> |
| <sub>多卡</sub> | <sub>RTX 4060 Ti 16GB +​ RTX 5060 Ti 16GB（​TP2）</sub> | <sub>vLLM Docker vllm/​vllm-​openai:muse-​glim…</sub> | <sub>官方 NVFP4 +​ DFlash-​2</sub> | <sub>chat 60.0–​60.3 /​ coding 105.0</sub> | <sub>32 GB 总显存；​同机 Qwen4 73.8、​Nemotron Cascade-​3 中位 98.31</sub> | <sub><a href="https://github.com/chuckajones-collab/local-ai-tuning-rtx-4060-ti-5060-ti">#111 chuckajones-​c…</a></sub> |
| <sub>多卡</sub> | <sub>2× Intel Arc B580 12GB（​TP=​2，​PCIe x1）</sub> | <sub>xe-​serve v0.18.0（​Intel Xe2 Level Zero…</sub> | <sub>W4A8 QAT +​ DFlash-​2…</sub> | <sub>51.6–​69.4（​最高 86.8）​；​16K in/​out 50.5；​32K in/​out 50.8</sub> | <sub>9.07/​9.07 GiB 每卡（​-​-​no-​vision）​；​PCIe x8/​x16 同配置 ~120–​165（​scaled）</sub> | <sub><a href="https://github.com/mrelmida/b580-xeserve-cookbook">#122 mrelmida</a></sub> |
| <sub>多卡</sub> | <sub>2× NVIDIA RTX 2080 Ti 22GB（​sm_​75，​280W，​TP2）</sub> | <sub>LaJiLao（​C+​+​17/​CUDA，​纯原生无 Python）</sub> | <sub>Unsloth UD-​Q4_​K_​XL +​ DFlash2 Q4_​K</sub> | <sub>单 token 46.5 /​ DFlash2 高接受 ~288（​128 token）</sub> | <sub>短上下文贪心单并发；​同仓 Qwen4 另列（​200.68）</sub> | <sub><a href="https://github.com/HeisenbergUwU/LaJiLao">#135 HeisenbergUwU</a></sub> |
| <sub>多卡</sub> | <sub>2× AMD Radeon RX 9070 XT 16GB…</sub> | <sub>llama.cpp-​rdna-​lab</sub> | <sub>GGUF Q6</sub> | <sub>44 tok/​s behind 400K tokens</sub> | <sub>—</sub> | <sub><a href="https://github.com/MrLordCat/llama.cpp-rdna-lab">#190 MrLordCat/​lla…</a></sub> |
| <sub>多卡</sub> | <sub>Jetson AGX Orin 64GB +​ RTX 3080…</sub> | <sub>orinfer 2-​worker (Orin +​ RTX 3080)</sub> | <sub>UD-​Q4_​K_​XL +​ DFlash2</sub> | <sub>12.99 tok/​s plain greedy（​8.43 单 Orin，​+​54.1%）</sub> | <sub>5.777 /​ 8.820 GiB weight arenas</sub> | <sub><a href="https://github.com/ampliq-dev/orinfer">#195 ampli q-​dev/​o…</a></sub> |
| <sub>多卡</sub> | <sub>2× AMD Vega 20 gfx906（​Radeon Pro VII…</sub> | <sub>VegaPulse v1.4.0（​C+​+​20/​HIP…</sub> | <sub>36B Aligned Q4_​W64 +​ Fused Inter-​Lay…</sub> | <sub>56.58（​17.67 ms/​tok，​2.61 tok/​step；​v1.4.0 峰值）</sub> | <sub>较基线 llama.cpp 37.9 +​49.3%；​PP=​2 +​ DFlash-​2 36.76（​128 tok）​…</sub> | <sub><a href="https://github.com/stopcrim007-dot/VegaPulse">#147 stopcrim007-​d…</a></sub> |
| <sub>多卡</sub> | <sub>AMD Radeon VII 16GB +​ Instinct MI50 16GB…</sub> | <sub>Scream engine-​mg（​HIP/​gfx906 自研 HFMA2/​f…</sub> | <sub>INT4 +​ DFlash-​2 drafter…</sub> | <sub>DFlash-​2 79–​135（​实测 121.6）​/​ 无草稿 58–​60</sub> | <sub>每卡 15.1 GiB（​含草稿）​；​对照 2×P100 52 无草稿 /​ 85–​94 有草稿；​约 4× llama.cpp</sub> | <sub><a href="https://github.com/tyrvidarBUB/Scream_MG_GFX906">#112 tyrvidarBUB</a></sub> |
| <sub>12GB</sub> | <sub>NVIDIA RTX 3060 12GB（​muse-​fast60）</sub> | <sub>muse-​fast60（​llama.cpp CUDA 补丁 +​ DFlash…</sub> | <sub>IQ2 38c +​ DFlash2</sub> | <sub>writing 中位 51.28；​Python pooled 96.50；​LRU 126.72（​空 1M 窗口）</sub> | <sub>自适应稀疏刷新 +​ CUDA Graphs；​1M 窗口适配 12GB 卡</sub> | <sub><a href="https://github.com/razorbladekisses/muse-fast60">#106 razorbladekis…</a></sub> |
| <sub>12GB</sub> | <sub>NVIDIA RTX 3060 12GB（​sm_​86，​256K）</sub> | <sub>llama.cpp e922afc 自定义 sm_​86 MMVQ 内核 +​…</sub> | <sub>AtomicChat IQ3_​XXS GGUF…</sub> | <sub>prose greedy 34.89–​44.63 /​ xhigh 24.52–​24.85…</sub> | <sub>17/​18 客观题；​120K needle 3/​3；​5/​5 bit-​identical；​峰值 12,016 MiB</sub> | <sub><a href="https://github.com/0xVirlx/muse-glimmer-1.5-rtx3060-12gb">#79 0xVirlx</a></sub> |
| <sub>12GB</sub> | <sub>NVIDIA RTX 3060 12GB（​HDLab Lightning FITQ t3…</sub> | <sub>HDLab Lightning 0.92.2</sub> | <sub>Muse FITQ t3 +​ DFlash2 drafter</sub> | <sub>26 tok/​s Dutch（​183 code；​⚠ 去审查衍生）</sub> | <sub>⚠ 62/​63 与 61/​63 测试</sub> | <sub><a href="https://github.com/Cardan64/bumblebee-llm-metingen">#199 Cardan64/​bumb…</a></sub> |
| <sub>11GB</sub> | <sub>NVIDIA RTX 2080 Ti 11GB…</sub> | <sub>HDLab Lightning Turing fork（​sm_​75 适配）</sub> | <sub>FITQ 1.0 t2（​t3 41.4 NoDraft）</sub> | <sub>61.7 tok/​s NoDraft（​3 次中位；​t3 41.4）</sub> | <sub>llama.cpp IQ3_​XXS 对照 23.37 decode /​ 834.3 prefill @P=​512…</sub> | <sub><a href="https://github.com/larrabee-kor/hdlab-Lightning-2080ti">#144 larrabee-​kor</a></sub> |
| <sub>10GB</sub> | <sub>NVIDIA CMP 90HX 10 GiB（​10GB 单卡，​Strata）</sub> | <sub>Strata（​89,482 输入 token 单请求）</sub> | <sub>Muse Glimmer 1.5 30B…</sub> | <sub>43.6（​生成 83 token；​三个预热轮保持 0.5 tok/​s 内）</sub> | <sub>3 个审计 key 全部召回；​DFlash Q4_​K @128K 移 1,011 FFN 组到 CPU 仅 1.8 tok/​s</sub> | <sub><a href="https://github.com/sshamanello/muse-glimmer-strata">#155 sshamanello</a></sub> |
| <sub>8GB</sub> | <sub>NVIDIA RTX 3060 Ti 8GB…</sub> | <sub>llama.cpp b13793 +​ glimmer Python CLI</sub> | <sub>GSQ-​RCO 7950m（​q8_​0 KV）​/​ rco-​7460m…</sub> | <sub>30.41 tok/​s–​31.00 16K 均衡（​32K 25.08，​64K 22.09，​128K 17.45）</sub> | <sub>⚠ ⚠ AtomicChat 去审查衍生权重；​16K 高精混合 6.75–​6.87 tok/​s；​空闲显存 208–​420 MiB</sub> | <sub><a href="https://github.com/Scanf-s/Muse-Glimmer-1.5-3060ti">#166 Scanf-​s</a></sub> |
| <sub>96GB</sub> | <sub>NVIDIA RTX PRO 6000 Blackwell 96GB…</sub> | <sub>Tessera /​ tesserax 0.8.26</sub> | <sub>EXLR8 k4 5.16bpw +​ FP8 KV</sub> | <sub>430.6 tok/​s 1 session（​8 sessions 749.6 为聚合）</sub> | <sub>QuantMark fidelity 99.1%；​RealMark 3,068.6 (A)</sub> | <sub><a href="https://github.com/bertholomus/muse-glimmer-1.5-30b-exlr8-tessera">#184 bertholomus/​m…</a></sub> |
| <sub>96GB</sub> | <sub>NVIDIA RTX PRO 6000 Blackwell 96GB…</sub> | <sub>Basalt fork (gsgun QAD8)</sub> | <sub>DERISKED QAD8 BF16STE4-​v2 (NVFP4 STE…</sub> | <sub>212.2 tok/​s C1（​C12 med 66.6 /​ agg 592.4 为聚合）</sub> | <sub>⚠ S4 gate n=​4136 KLD 0.01740 /​ top-​1 92.58%；​DERISKED 重打包</sub> | <sub><a href="https://github.com/gsgun/muse-glimmer-1.5-qad8-bf16ste3-rtx-pro-6000">#192 gsgun/​muse-​gl…</a></sub> |
| <sub>96GB</sub> | <sub>NVIDIA RTX PRO 6000 Blackwell 96GB…</sub> | <sub>Basalt fork (gsgun QAD8)</sub> | <sub>DERISKED QAD8 BF16STE3 (NVFP4 STE QA…</sub> | <sub>197.5 tok/​s C1（​C12 med 53.0 为聚合）</sub> | <sub>⚠ S4 gate KLD 0.01916 /​ top-​1 92.65%；​DERISKED 重打包</sub> | <sub><a href="https://github.com/gsgun/muse-glimmer-1.5-qad8-bf16ste3-rtx-pro-6000">#193 gsgun/​muse-​gl…</a></sub> |

## TL;DR

- **32GB 单卡选 RTX 5090 INT4 + DFlash2**：官方 271.8 tok/s @128 输入，128K 输入仍有 182.7（[Meta 博客](https://research.meta.ai/blog/muse-glimmer-1-5)）。
- **DFlash-2 收益看场景**：草稿接受 code 45–51% / tool 57–61% / prose 仅 12–14%，code 从 88 提到 215 靠的是代码类高重复（[tonyd2wild](https://github.com/tonyd2wild/Muse-Glimmer-1.5-30B-2x-RTX3090)）。
- **1M 上下文的关键是 KV 量化**：13 个全局层用 q4_1，1M KV 仅 4.06 GiB（f16 为 13.0 GiB），两张 3090 装得下（[tonyd2wild](https://github.com/tonyd2wild/Muse-Glimmer-1.5-30B-2x-RTX3090)）。
- **Mac 上 llama.cpp Q4_K 最快**：M5 Pro 64GB 18.23 tok/s @512，三构建（llama.cpp / MLX 4-bit / MLX 8-bit）都跑满 1M KV 且质量套件 50/50（[pratikgx](https://huggingface.co/datasets/pratikgx/muse-glimmer-15-30b-m5-pro-mac-mini-bench)）。
- **Unsloth UD-Q4_K_XL 170 tok/s @RTX 5090**：15.69 GB，99.90% 权重精确匹配 Meta QAT checkpoint；UD 13 档 Top-1 88.87–98.60%（[Unsloth](https://unsloth.ai/docs/models/muse-glimmer)）。
- **官方 AA 智能指数 34 / DeepSWE 74.1**：17 项评测 15 项最优；每任务输出 66.2K token，比 Qwen4-35B-A3B（205.1K）省 68%（[Meta 模型卡](https://huggingface.co/meta-models/Muse-Glimmer-1.5-30B)）。
- **Apache 2.0**：权重与推理引擎 muse-inference 均开源，可商用。
- **社区一手实测覆盖 7 类平台**（124 条，十一轮收录）：NVIDIA / Apple / AMD / Intel / 昇腾 NPU / Google TPU / 服务器卡。代表值：RTX 5090 NVFP4 满 1M 341–376（[mxfp0](https://github.com/mxfp0/Muse-Glimmer-1.5-30B-NVFP4-RTX-5090)）、RTX 5090 CUDA 原生 428（[filliptm](https://github.com/filliptm/muse-glimmer-cuda)）、V100 16GB 满血 DFlash 331（[VoltaXceed](https://github.com/wjsghk7664/VoltaXceed-Dense)）、Intel Arc B70 DFlash 98（[mjsabby](https://github.com/mjsabby/muse-glimmer-intel-serve)）、昇腾 950 NPU 258.8（[SGLang](https://github.com/sgl-project/sglang/issues/59629)）、Google TPU v6e-1 64.7（[trillengine](https://github.com/novagwamrtx-hub/trillengine)）、M5 Ultra Helion 67.2（[executorch](https://github.com/pytorch/executorch/issues/27085)）——详见 [第一轮](assets/community/github-2026-12-19/README.md) / [第二轮](assets/community/github-2026-12-19b/README.md) / [第三轮](assets/community/github-2026-12-20/README.md) 社区档案。

**常见叫法 / Aliases**（便于搜索）：

| 写法 | 说明 |
| --- | --- |
| `Muse-Glimmer-1.5-30B` | 官方 Hugging Face 仓库名（BF16 全精度） |
| `Muse Glimmer 1.5` | 官方产品名（Meta Superintelligence Labs） |
| `Muse-Glimmer-1.5-30B-GGUF` | 官方 GGUF（INT4 Q4_K + mmproj + DFlash-2 drafter） |
| `Muse-Glimmer-1.5-30B-NVFP4` | 官方 NVFP4 QAT（Blackwell） |
| `Muse-Glimmer-1.5-30B-INT4` | 官方 INT4 QAT（引擎作者用，非直接加载） |

### 关键图表：作者与社区实测

各档精度代价见第 2 节；跨模型质量对比见上方全景图与 [选型对决器](assets/decision.html)。以下 8 张图与姊妹仓的图表排布一致，数据来自本仓收录的 124 条一手实测（Meta 官方 / Unsloth / pratikgx / tonyd2wild 及 14 个社区仓，逐条见下方完整明细与 [BENCHMARKS](assets/BENCHMARKS.md)）。

**1) 并发吞吐 vs 单请求速度**

<picture><source media="(prefers-color-scheme: dark)" srcset="assets/author/dark/concurrency.svg"><img src="assets/author/concurrency.svg" alt="并发吞吐 vs 单请求速度"></picture>

**2) 按场景解码速度**

<picture><source media="(prefers-color-scheme: dark)" srcset="assets/author/dark/decode-by-scenario.svg"><img src="assets/author/decode-by-scenario.svg" alt="按场景解码速度"></picture>

**3) 引擎选择**

<picture><source media="(prefers-color-scheme: dark)" srcset="assets/author/dark/engine-decision.svg"><img src="assets/author/engine-decision.svg" alt="引擎选择"></picture>

**4) DFlash-2 投机解码开关**

<picture><source media="(prefers-color-scheme: dark)" srcset="assets/author/dark/mtp-on-off.svg"><img src="assets/author/mtp-on-off.svg" alt="DFlash-2 投机解码"></picture>

**5) 按长度预填充**

<picture><source media="(prefers-color-scheme: dark)" srcset="assets/author/dark/prefill-by-length.svg"><img src="assets/author/prefill-by-length.svg" alt="按长度预填充"></picture>

**6) 公开基准对比**

<picture><source media="(prefers-color-scheme: dark)" srcset="assets/author/dark/public-benchmark-comparison.svg"><img src="assets/author/public-benchmark-comparison.svg" alt="公开基准对比"></picture>

**7) 量化精度 vs 显存**

<picture><source media="(prefers-color-scheme: dark)" srcset="assets/author/dark/quant-accuracy-vram.svg"><img src="assets/author/quant-accuracy-vram.svg" alt="量化精度 vs 显存"></picture>

**8) 显存占用**

<picture><source media="(prefers-color-scheme: dark)" srcset="assets/author/dark/vram-budget.svg"><img src="assets/author/vram-budget.svg" alt="显存占用"></picture>

> 模型：Muse Glimmer 1.5（2026-12-18 开源，Apache 2.0）
> 架构：29.6B 稠密（含 ~1.8B ViT-G/14 感知编码器），52 层，GQA 32Q/2KV，3:1 局部/全局注意力，原生 1M+ 上下文，文本/图像/视频输入
> 本仓库收集公开来源的实测：量化档位、硬件、引擎三维交叉下的速度与质量。完整数据与来源见 [BENCHMARKS.md](assets/BENCHMARKS.md)。

## 1. 先说 24GB 怎么选

24GB 卡（RTX 4090 / RX 7900 XTX / Arc Pro B60）是官方明确列出的消费档：**权重 + 1M KV ≈ 22.1 GiB（INT4 QAT），另需 2.5–3.5 GiB 计算/激活缓冲**。官方注明 24 GiB 卡可跑 512K 上下文；要上 1M 需把视觉编码器卸载到 CPU（[Meta 博客](https://research.meta.ai/blog/muse-glimmer-1-5)）。

| 用途 | 推荐量化 | 权重驻留 | 实测解码 | 精度 |
| --- | --- | ---: | ---: | --- |
| 32GB 主力 | INT4 QAT + DFlash2 | ~22.1 GiB（含 1M KV） | 271.8 tok/s @128（官方） | 官方 16 项基准平均下降 2.0% |
| 32GB Blackwell | NVFP4 QAT + DFlash2 | ~21.8 GiB（含 1M KV） | 258.6 tok/s @128（官方） | 平均下降 1.3% |
| 24GB 单卡 | INT4 GGUF Q4_K | 15.7 GB 权重 | 512K 上下文（官方档） | Q4_K 是 Meta QAT 权重无损重打包 |
| 16GB 起步 | Unsloth UD-Q4_K_XL | 15.69 GB | 170 tok/s @RTX 5090 | 99.90% QAT 权重精确 |
| 多卡 1M | Q4_K GGUF，global KV q4_1 | 19,964+17,258 MiB（2×3090） | tool 260 / code 215 tok/s | 80K 针命中；固定质量套件通过 |
| 无损参考 | BF16 | 59.6 GB + 草稿 5.5 GB | —（质量参考） | 原始权重 |

关键点：这张卡的瓶颈是**KV 精度**和 **DFlash-2 草稿接受率**，不是下载体积。13 个全局层用 q4_1 KV，1M 从 13.0 GiB 降到 4.06 GiB；39 个滑窗层只留 2048 窗口。

### 硬件档位速查

| 显存 / 内存 | 可用量化 | 实测参考 | 说明 |
| --- | --- | --- | --- |
| 16GB+ | UD-Q4_K_XL / Q4_K | 170（Unsloth 5090）/ 15.7 GB 权重 | 官方推荐 17GB+ |
| 24GB | INT4 QAT（512K） | RTX 4090 / RX 7900 XTX / Arc Pro B60 | 1M 需 vision CPU 卸载 |
| 32GB | INT4 / NVFP4 + DFlash2 | RTX 5090 271.8 / 258.6（官方） | 1M 上下文满配 |
| 统一内存 64GB | llama.cpp Q4_K / MLX 4-bit | M5 Pro 18.23 / 14.97 | 满 1M KV 占 30.0 / 28.9 GB |
| 多卡 2×24GB | vLLM INT4 TP2 / llama.cpp Q4_K | 553 code / 260 tool | 聚合 854 @C16，不与单流混排 |
| 服务器 | A100 / MI300X（官方） | 218.8 / 160.0 @128 | H100 / PRO 6000 / B300 见官方表 |

## 2. 量化保真度：Unsloth UD v3.1 与官方 QAT

协议：Unsloth 用约 695K tokens / 10 任务域（Wikipedia、chat、code、math、中/日/法、多语网页、多语 chat、32K 长上下文），逐档 Top-1 一致率与 KLD，参考对象为 **BF16 GGUF**（[Unsloth 官方文档](https://unsloth.ai/docs/models/muse-glimmer)）。

| 量化 | 磁盘体积 | Avg Top-1 ↑ | Avg KLD ↓ |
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

结论：**UD-IQ4_XS（15.68 GB / 94.86%）是 BF16 曲线 16GB 档甜点**；UD-Q5_K_M 起 Top-1 超 96%。**重要口径**：UD-Q4_K_XL 与 NVFP4 是 Meta QAT 权重（与 BF16 是不同的模型），Unsloth 明确不放在 BF16 曲线上——它们要与自身 QAT 精确参考比：

| QAT 量化 | 磁盘 | vs QAT checkpoint 权重精确率 | mean KLD（llama.cpp） |
| --- | ---: | ---: | ---: |
| Unsloth UD-Q4_K_XL | 15.69 GB | 99.90% | 0.01330 |
| Meta 自带 INT4 Q4_K | 15.69 GB | 96.59% | 0.01348 |
| 朴素重量化 Q4_K | 15.69 GB | 5.97% | 0.08135 |

官方口径：INT4 在 16 项基准上平均精度下降 **2.0%**，NVFP4 下降 **1.3%**（[Meta 模型卡](https://huggingface.co/meta-models/Muse-Glimmer-1.5-30B)）。

### 更多量化图表

逐档保真度见 [Unsloth 官方文档](https://unsloth.ai/docs/models/muse-glimmer)；原始表格照录见 [`assets/community/unsloth/README.md`](assets/community/unsloth/README.md)。

## 3. 速度：DFlash-2 与 1M KV

**DFlash-2 投机解码**（tonyd2wild，2×RTX 3090，Q4_K QAT GGUF，草稿接受按位置 75%→8%，平均 3.8 token/step，单流解码 tok/s）：

| 场景 | 解码 tok/s | 草稿接受率 |
| --- | ---: | --- |
| Tool call | 259–260 | 57–61% |
| Code | 215–231 | 45–51% |
| Reasoning (high) | 189 | 34–38% |
| Prose | 88 | 12–14% |

接受率随位置下降（pos1 75% → pos15 8%）；**重复度高的任务收益大，自由写作几乎无收益**。另一套 2×3090 llama.cpp 配方的 3 流聚合 code 达 320 tok/s，但每流降到 134——聚合吞吐不是单流速度。

**1M KV 的关键**（同一配方）：13 个全局层（第 3,7,…,51 层）用 `q4_1` KV，39 个滑窗层用 f16 环；1M 全局 KV 从 f16 的 13.0 GiB 降到 **4.06 GiB**，滑窗环约 0.63 GiB。启动加 `-ctk q4_1 -ctv q4_1 --cache-type-k-swa f16 --cache-type-v-swa f16`（[llama.cpp PR #35154](https://github.com/ggml-org/llama.cpp/pull/35154)）。

**M5 Pro 三构建横评**（pratikgx，64GB 统一内存，全部满 1M KV，temp 0，reasoning low，256 gen）：

| 构建 | @512 | @128K | prefill @16K | TTFT @128K | 1M 内存 |
| --- | ---: | ---: | ---: | ---: | ---: |
| llama.cpp 4-bit Q4_K | **18.23** | 12.80 | 321.96 | 559.61 s | 30.029 GB |
| MLX 4-bit (QAD INT4) | 14.97 | 12.07 | 285.36 | 567.74 s | 28.851 GB |
| ⚠️ MLX 8-bit oQ8e | 9.83 | 8.61 | **398.12** | **393.49 s** | 43.651 GB |

三构建固定质量套件 v1 均为 **50/50**（math 20/20、code 10/10、IF 10/10、tool 5/5、32K 针 5/5）——8-bit 未带来质量提升，只换来更快的 prefill 和更早的首 token。

### 按你的硬件找方案（一手实测）

> 每行是一条**同机同配置**的实测路线：硬件 → 引擎 → 量化/精度 → 关键参数 → 结果。数字不可跨行直接比较，但可以按硬件对号入座后照参数复现；完整条件见 [BENCHMARKS 第 1 节](assets/BENCHMARKS.md#1-矩阵总览)。

| 你的硬件 | 引擎 | 量化 / 精度 | 关键参数与方法 | 实测结果 | 适用 |
| --- | --- | --- | --- | --- | --- |
| RTX 5090 32GB | muse-inference | INT4 QAT + DFlash2 | batch=1，128 tok 输入 | 271.8 tok/s（官方） | 单卡最快 |
| RTX 5090 32GB | muse-inference | NVFP4 QAT + DFlash2 | batch=1 | 258.6 tok/s（官方） | Blackwell |
| 2×RTX 3090 24GB | vLLM INT4 | fractional_q4 W4A8 + INT8 KV | TP2，DFlash2 15 drafts | 553 code / 854 聚合 | 服务化 |
| 2×RTX 3090 24GB | llama.cpp | Q4_K GGUF + q4_1 KV | 1M 统一 KV 池，8 slots | 260 tool / 215 code | GGUF 路线 |
| M5 Pro 64GB | llama.cpp | Q4_K | 1M KV，temp 0 | 18.23 @512 | Mac 生成最快 |
| M5 Pro 64GB | MLX | 8-bit oQ8e | 1M KV | 398 prefill @16K | 长文档首 token |
| RTX 5090 | Unsloth | UD-Q4_K_XL | 15.69 GB | 170 tok/s | 量化质量 |

**调参三条铁律**：① INT4/NVFP4 是 QAT 权重，别从 BF16 朴素重量化（KLD 差 6 倍）；② KV 用 q4_1 全局 + f16 滑窗，1M 才装得下；③ 引擎分工：**vLLM 服务化最快，llama.cpp GGUF 最通用，muse-inference 官方参考，MLX 适合 Mac**。

## 4. 量化格式可换档（mix & match）

Muse Glimmer 1.5 的权重有 5 种官方发布格式（[GETTING_STARTED.md](https://huggingface.co/meta-models/Muse-Glimmer-1.5-30B/blob/main/GETTING_STARTED.md)）：**BF16**（59.6 GB + 5.5 GB 草稿）、**GGUF INT4 Q4_K**（17.4 GB + 1.9 GB mmproj + drafter，推荐 llama.cpp）、**NVFP4**（17.4 GB + 1.9 GB，SGLang/vLLM on Blackwell）、**INT4 packed**（16.0 GB + 1.8 GB，引擎作者/自定义转换）、**ExecuTorch**（muse-inference）。DFlash-2 drafter 四种精度（INT4/NVFP4/Q8_0/BF16）验收率 24.1–24.8%，可任意搭配。

视觉编码器（~1.8B ViT-G/14）是 PTQ 混合精度包，GGUF 里是 `Q4_1`/`Q8_0`；24GB 上要跑 1M 可把视觉编码器卸载到 CPU——多张 24GB 卡则靠 q4_1 KV 直接装下。

## 5. 其他格式

- **Unsloth UD v3.1 GGUF**：13 档 BF16 基准曲线 + QAT 精确转换分析（UD-Q4_K_XL 99.90% 精确），详见第 2 节。
- **MLX / oQ8e**：Mac 路线，8-bit 重打包 prefill 最快但生成最慢（pratikgx 三构建）。
- **muse-inference**：Meta 官方引擎（PyTorch + ExecuTorch + Helion），`uv pip install muse-inference && muse-inference pull glimmer_1_5 && muse-inference serve`。

## 6. 24GB 还能跑的其他量化来源

除官方权重外，2026-12-19 又查到这些来源，按可靠度排序：

| 来源 | 档位 | 体积 | 可行性 | 备注 |
| --- | --- | --- | --- | --- |
| [Meta GGUF 官方](https://huggingface.co/meta-models/Muse-Glimmer-1.5-30B-GGUF) | INT4 Q4_K + mmproj + drafter | 17.4+1.9 GB | 24GB 512K / 32GB 1M | 官方推荐 llama.cpp 路线 |
| [Unsloth UD](https://unsloth.ai/docs/models/muse-glimmer) | UD-IQ2_XXS → Q8_0 + UD-Q4_K_XL | 10.74–29.61 GB | 12–32 GB 各档 | 逐档保真度表；QAT 精确转换 |
| [tonyd2wild vLLM](https://github.com/tonyd2wild/Muse-Glimmer-1.5-30B-vLLM-2x-RTX3090) | fractional INT4 glimmer_q4 | — | 2×3090 | 553 tok/s code，27/28 通过 |
| [tonyd2wild llama.cpp](https://github.com/tonyd2wild/Muse-Glimmer-1.5-30B-2x-RTX3090) | Q4_K GGUF + q4_1 KV | 19.2 GB 全套 | 2×3090 1M | 80K 针命中 |
| [pratikgx 数据集](https://huggingface.co/datasets/pratikgx/muse-glimmer-15-30b-m5-pro-mac-mini-bench) | Q4_K / MLX 4-bit / 8-bit | 15.7–33.4 GB | M5 Pro 64GB | 三构建 50/50，原始数据全公开 |

结论：
- 想“能跑且最快”：**RTX 5090 INT4 + DFlash2**（271.8 tok/s @128，官方）。
- 想“服务化多并发”：**vLLM INT4 TP2**（553 code 单流 / 854 聚合 @C16）。
- 想“量化质量有据”：**Unsloth UD-Q4_K_XL**（15.69 GB / 99.90% QAT 权重精确 / 170 tok/s）。
- 注意 License：Apache-2.0，权重与引擎均可商用。

## 7. 启动示例（llama.cpp）

官方 GGUF + DFlash-2 drafter，llama.cpp 需 b10355+（支持 `muse-glimmer` 架构）与 PR #35153/#35154（视频 + 混合 SWA KV）：

```bash
# 思考模式（写代码 / Agent 推荐）
llama-server \
  -m Muse-Glimmer-1.5-30B-INT4-Q4_K.gguf \
  --mmproj mmproj-Muse-Glimmer-1.5-30B-INT4.gguf --image-max-tokens 4096 \
  --model-draft dflash-Muse-Glimmer-1.5-30B-INT4-Q4_K.gguf \
  --spec-type draft-dflash --spec-draft-n-max 15 -ngld 999 \
  -ngl 999 -fa on -c 65536 \
  --temp 1.0 --top-p 0.95 --top-k 64
```

```bash
# 1M 上下文 + 4-bit 全局 KV（24GB 多卡 / 大内存）
llama-server \
  -m Muse-Glimmer-1.5-30B-INT4-Q4_K.gguf \
  --model-draft dflash-Muse-Glimmer-1.5-30B-INT4-Q4_K.gguf \
  --spec-type draft-dflash --spec-draft-n-max 15 \
  -ctk q4_1 -ctv q4_1 --cache-type-k-swa f16 --cache-type-v-swa f16 \
  -ngl 999 -fa on -c 1048576 --split-mode layer --temp 1.0 --top-p 0.95 --top-k 64
```

一键脚本：[`run-24gb.sh`](assets/run-24gb.sh) / [`run-24gb.ps1`](assets/run-24gb.ps1)，参数可用环境变量覆盖。实测请按 [`benchmarks-README.md`](assets/benchmarks-README.md) 的表格追加一行。

坑位提醒：
- CUDA 编译需把 `q4_1-q4_1` 加进 `-DGGML_CUDA_FA_QUANTS`；视频输入需 `ffmpeg`/`ffprobe` 在 PATH。
- `reasoning_effort` 只能设 `low/medium/high/xhigh`，大小写敏感（`"LOW"` 返回 500），默认 xhigh；`max_tokens` 要给 reasoning 留预算。
- QAT 权重别从 BF16 朴素重量化到小 group size——会重新舍入训练网格，PPL 退化约 3%。
- 24GB 单卡 1M 需把视觉编码器卸载到 CPU；只有 512K 能全在卡上。

## 8. 常见问题 / FAQ

**Q：INT4 和 NVFP4 选哪个？**
A：Blackwell（RTX 50 系）选 NVFP4（原生 Tensor Core，平均精度损失 1.3%）；Apple/pre-Blackwell NVIDIA/AMD/Intel/CPU 选 INT4（INT8 加速，损失 2.0%）。两者权重+1M KV 分别约 21.8 / 22.1 GiB。

**Q：DFlash-2 为什么有时快有时没用？**
A：草稿接受率决定收益——code/tool 50–60% 接受能到 215–260 tok/s，自由 prose 只有 12–14% 接受（88→约 100）。M5 Pro 随机词提示只有 10–21% 接受，但真实视觉核查题 56/75 接受能到 71.85 tok/s。

**Q：Unsloth UD-Q4_K_XL 和 UD-IQ4_XS 都是 4-bit，为什么分开？**
A：UD-IQ4_XS 从 BF16 量化、参考 BF16 曲线（94.86% Top-1）；UD-Q4_K_XL 从 Meta QAT checkpoint 直转、参考 QAT checkpoint（99.90% 权重精确）——两个不同模型，Unsloth 明确不放同一条曲线。

**Q：M5 Pro 上 llama.cpp / MLX / 8-bit 选哪个？**
A：生成速度选 llama.cpp Q4_K（18.23）；长文档首 token 选 MLX 8-bit（TTFT 393 s vs 4-bit 568 s）；三构建质量套件都 50/50，质量无差别。

**Q：能用商业用途吗？**
A：Apache-2.0，权重与 muse-inference 引擎均可商用。

## 9. 更新记录 / Changelog

- 2026-12-19：初版。13 条实测 / 5 引擎，全部逐条溯源到 Meta 官方博客/模型卡/GETTING_STARTED、Unsloth 官方文档、pratikgx 一手数据集、tonyd2wild 两套 GitHub 配方。
- 2026-12-19：结构与姊妹仓 `qwen4-35b-a3b-benchmarks`、`mistral-5-nano-nemochonk-95b-benchmarks` 对齐——10 节 README、8 张 author 图（明暗）、4 个社区档案、启动脚本、实测模板、双语交接/项目总结；全景/硬件速查/速度/对决器齐全。
- 2026-12-19：全景图用 Unsloth UD 13 档 Top-1 曲线 + Meta 官方 5 模型同协议表复算 index；QAT 权重（INT4/NVFP4）用菱形标 ⚠ 不与 BF16 曲线混比。

- 2026-12-20（页面优化）：速度图重做为全量 71 条单流「设备 × 量化模型 × 引擎」分组条形图（按量化族着色、标场景与 ⚠）；首图水印统一为仓库全名；首页改为三图直出（图前不再放大段说明）；75 条明细合并为一张小字表（档位列按显存归类、无横向滚动）。

- 2026-12-21（六轮）：矩阵 75→**83 条**——新增 8 条社区一手：PS5 实机混合 IQ 量化（JSON/代码 47.81–48.66）、DGX Spark TensorFold 官方 NVFP4（C1 52.9、预填 4,996）、RX 7900 XT 20GB UD-Q3_K_XL（code_g 99.60）、RTX 3060 12GB 自定义 sm_86 内核（code 202.71）、M5 Pro Splash 单流 code 78.7、RTX 3090 chaOS 裸机（wall 267）、Blackhole P150A BFP4（tg128 21.06）、RTX 5090 jade（reasoning 257）。速度图扩至 79 条单流。

- 2026-12-22（七轮）：矩阵 83→**88 条**——新增 5 条社区一手：RTX 5090 vLLM SM120 FP8 注意力（c=1 254.4、预填 16,216；84）、R9700 radiance 2.11.0（文件编辑 390；85）、L40S NVFP4（散文 107.05、sparkDash 97.1%；86）、RTX 5090 mengine（tg256 917；87，⚠ 去审查 v2）、RX 9070 XT EXL3 3.0bpw（code 128.2；88）。速度图扩至 84 条单流。

- 2026-12-23（八轮）：矩阵 88→**95 条**——新增 7 条社区一手：RTX 5060 Ti 16GB Betelgeuse（code 113 / reasoning 82 / prose 35；89）、RTX 5090 Laptop QALT（pooled 169.09，100/100 自然停止；90）、DGX Spark SGLang（C1 49.7 / C8 300；91）、RTX 3090 YURI-1M（1M 纯 VRAM，greedy 136.3 / 突发 419.8；92）、RTX 3090 Glimmer-3090（32K 112.4；93）、R9700 HIP Recipe（code 中位 130.09；94）、RX 7900 XTX Citri（Python DFlash2 143.24；95）。速度图扩至 91 条单流。

- 2026-12-24（九轮）：矩阵 95→**105 条**——新增 10 条社区一手：CMP 170HX/A100 amperegen（252.33 均值 / 632.26 峰值；96）、Tesla V100 Strata（88；97）、TITAN RTX glimmer-turbo-sm75（230.2；98）、2×T4 1M（97.8 热稳定；99）、2×3090 silex（325 中位；100）、RTX 5090 mengine 5 分支树（424.4；101）、2×4070 Ti vLLM（191.2 单 agent；102）、RX 7900 XTX Citri（202 code；103）、M5 Max NukeTorch（177.3；104）、RX 9070 XT XVI（145–154 code；105）。速度图扩至 101 条单流。

- 2026-12-25（十轮）：矩阵 105→**116 条**——新增 11 条社区一手：RTX 3060 muse-fast60 IQ2 38c（writing 51.28；106）、2×2080 Ti SGLang Q8+DF2（96；107）、Arc Pro B70 B-Line（162 @103–126K；108）、DGX Spark BARE（272.0 copy/edit；109）、Olares One Strata GSQ-RCO IQ3_XXS（113–117 short；110）、4060Ti+5060Ti vLLM（60.3 chat；111）、Radeon VII+MI50 Scream HIP（121.6；112）、RTX 4090 glimmer（56.76 raw T=1；113）、M5 Pro muse-inference（41.9；114）、RTX 3090 Strata agentic（227–320；115）、RTX 5090 phylotic（355.4；116）。速度图扩至 112 条单流。

- 2026-12-26（十一轮）：矩阵 116→**124 条**——新增 8 条社区一手：RX 9070 XT tj-rdna4-hip（code/edit 237–384；117）、RTX 5070 Ti OROCHI 纯 Vulkan（60.9；118）、M5 Max NukeTorch 2.0（188.0；119）、M5 Max Blood（50.6，128/128 bit-exact；120）、RTX 4060 Ti DFlash-2 vs SoloSpec（62.34；121）、2×Arc B580 xe-serve（51.6–69.4；122）、RX 6800 NoTensorStrata（59.2；123）、RTX 3090 QEngine（160 text / 288 code；124）。速度图扩至 120 条单流；新增「同体积量化质量对比」图（assets/unified/quality/）。

- 2026-12-26（五包对决）：顶部新增「Hugging Face 五个量化包对决」图（官方 NVFP4 / STQ 3.50 / STQ 3.00 / Coder393 NVFP4 / Coder393 STQ 3.00，跑分 × 质量 × 速度 × 本地选型），给出结论：综合最佳 `STQ-3.50bpw-Attn4.00`，16GB 单卡 `STQ-3.00bpw-Attn3.50`，最强编码 Coder393 `STQ-3.00bpw-Attn3.50`。\n\n
- 2026-12-31（十六轮）：矩阵 167→**179 条**——新增 12 条一手实测：RX 9070 XT rdna4-lab EXL3/Coder393 Radiance Wave3 95.6–162.4、RTX 4090 L0xRE V3-Low 236.0、DGX Spark BARE 272.0、M5 Pro PolyStrata 175.1、RTX 5090 FLYX 405.6 / amperegen 412、RTX 3090 M3TiS QAD 288.3 / glimmer-turbo 343.9、16GB Mac IsoPhysics 18.67（⚠衍生）；质量图新增同协议 J（rdna4-lab KLD）与 K（L0xRE V3 QSA WT2），共 13 组 46 行；速度图 163→175 条单流；原始记录与 caveat 见 [github-2026-12-31](assets/community/github-2026-12-31/README.md)。
- 2027-01-01 社区档案（180–190 原始记录与 caveat）：[assets/community/github-2027-01-01/README.md](assets/community/github-2027-01-01/README.md)
- 2027-01-02 社区档案（191–199 原始记录与 caveat）：[assets/community/github-2027-01-02/README.md](assets/community/github-2027-01-02/README.md)
- 2027-01-01（十七轮）：矩阵 179→**190 条**——新增 11 条一手实测：DGX Spark TandemEngine EXL3 3.25/4.00-H5/H6 73.0/54.6、Tessera EXLR8 k3/k4 140.4/296.0/430.6、RTX 5090 SAKPUNG 252.6、RTX 4090 196.4、RX 9070 XT OctaQuanta e8p12/S4_K 54.2/44.7、RX 9070 XT+R9700 huihui IQ4R 174（⚠衍生）、2×RX 9070 XT Q6 44；质量图新增同协议 L（OctaQuanta 60×512 PPL/KLD：s4k 6.7764/0.027 优于 Meta INT4 6.8444）、M（TandemEngine EXL3 4.00-H6 KL 0.0212）与 ⚠ 跨协议参考（Tessera QuantMark 99.1%），共 16 组 56 行；速度图 175→186 条单流；原始记录与 caveat 见 [github-2027-01-01](assets/community/github-2027-01-01/README.md)。
- 2027-01-02（十八轮）：矩阵 190→**199 条**——新增 9 条一手实测：RTX 3090 Glimmer 3090 FITQ T4 115.0、RTX PRO 6000 gsgun QAD8 STE4-v2/STE3 212.2/197.5（⚠DERISKED 重打包）、Jetson AGX Orin orinfer 17.61 / Orin+RTX 3080 12.99、RX 6800 XT BLACKADDER Q8 29.56（⚠）与 INT4-Q4_K 1M 25.57、RX 9060 XT AMPERE 15.1、RTX 3060 HDLab FITQ t3 26（⚠）；质量图扩充 QuantMark 组（FITQ T4 KLD 0.008595 / 99.14% 优于 Meta INT4 0.040872）并新增同协议 P（QAD8 STE4-v2 KLD 0.01740），共 17 组 62 行；速度图 186→195 条单流；原始记录与 caveat 见 [github-2027-01-02](assets/community/github-2027-01-02/README.md)。

## 10. 数据来源

- 2026-12-27（十二轮）：矩阵 124→**142 条**——新增 18 条社区一手：M4 Pro strata-metal（UD-IQ3_M 36.5 / GSQ-RCO 43.1；125–126）、RTX 5070 Ti muse-glimmer-cuda EXL3 HQ-4.00 + SoloSpec（106.6；127）、RTX PRO 6000 EXL3-SC-QAD 1.93bpw（248.24；128）与 SC-ToolCal 1.88bpw（222.2；129）、RTX 5090 BFuzed16 / 8.19 / 4.46（65 / 115 / 181；130–132）、RTX 3090 glimmer-turbo-win Q5 去审查（138；133，⚠）与 glimmer-forge（261.2；134）、2×RTX 2080 Ti LaJiLao（46.5；135）、EVO-X2 Strix Halo（21.8；136）、Radeon 8065S DFlash 原型（62.1；137）、RX 7900 XTX Windows citri（180；138）、L4 DFlash-2（40.5；139）、MI50 gfx906（29.3；140）、DRIVE Thor pico-thor NVFP4（165.2；141）与 Coder393（95.52；142，⚠）。速度图扩至 138 条单流；质量图新增同协议 BFuzed 分级（BFuzed8.19：KLD 0.000101 / Top-1 99.70%）与 Yash456k EXL3-SC 1.93bpw（PPL 8.15 / Top-1 77.50%）。
- 2026-12-28（十四轮）：矩阵 142→**150 条**——新增 8 条社区一手：ouroborosofficial STQ 3.50 16GB 配方（RTX 5080 加权 427.6，UGU_BF16 KLD 0.036081）、RTX 2080 Ti HDLab Lightning FITQ t2 61.7、Tenstorrent Blackhole P150a tt-muse 28.1、H365+880M 核显 Vulkan 25.65、2×Vega 20 VegaPulse TP2 56.58、RTX 3090 baku2 177.0、RTX 5080 PyRin v5 128K 213.5、M1 Pro pewter 14.09。速度图扩至 146 条；质量图新增同协议 F（STQ 3.50 UGU_BF16 0.036081）。
- 2026-12-29（十四轮）：矩阵 150→**158 条**——新增 8 条社区一手：RTX 5090 Outshine 580 编码轮（官方 NVFP4 + int8 KV）、RTX 4090 Basalt-Ada DSpine LoRA 240.7、RTX 3080 20GB×2 vLLM TP2 145、RTX 2000 Ada MuseCore 68.3、DGX Spark REXL3 共驻 58.1、CMP 90HX 10GB Strata 43.6、RTX A5000 muse-rs 40 @321K、GB10/5090 QAT DFlash2 33.02。
- 2026-12-30（十五轮）：矩阵 158→**167 条**——新增 9 条社区一手：Mac Studio M5 Ultra glimmer_metal 537.7–556.7、8×DGX Spark 单用户 549.0、RTX 5090 glimmer-rs 417.6、2×2080 Ti T-Engine 279.5、M5 Max muse-metal 188.1、RX 9070 XT EXL3 SC-3.0 105–118、RTX 5070 Ti KVMem 1M 64.1、RTX 5090 vLLM 256K 64.5、RTX 3060 Ti GSQ-RCO 30.41。质量图新增同协议 G/H/I（Q4_K_M 32k KL 0.0556 较 NVFP4 0.1724 低 3.10×；EXL3 SC-3.5 KL 0.0098）。
- 姊妹基准仓：[qwen4-35b-a3b-benchmarks](https://github.com/lifeidle/qwen4-35b-a3b-benchmarks) · [mistral-5-nano-nemochonk-95b-benchmarks](https://github.com/lifeidle/mistral-5-nano-nemochonk-95b-benchmarks) · [llm-quant-benchmarks](https://github.com/lifeidle/llm-quant-benchmarks) · [qwen4-27b-flash-air-forecast](https://github.com/lifeidle/qwen4-27b-flash-air-forecast)

- 项目文档：[项目总结](assets/PROJECT_SUMMARY.md) · [AI 交接文档](assets/HANDOFF.md)
- [Meta 官方模型卡](https://huggingface.co/meta-models/Muse-Glimmer-1.5-30B)（架构、基准表、AA 指数、量化方案、Artifacts）
- [Meta 官方博客](https://research.meta.ai/blog/muse-glimmer-1-5)（5 设备 × 6 长度的 prefill/decode 表、量化对比、硬件档位）
- [GETTING_STARTED.md](https://huggingface.co/meta-models/Muse-Glimmer-1.5-30B/blob/main/GETTING_STARTED.md)（8 个仓库、引擎命令、采样参数）
- [Unsloth 官方文档](https://unsloth.ai/docs/models/muse-glimmer)（UD v3.1 13 档 Top-1/KLD、INT4 QAT 分析、drafter 精度）
- [pratikgx 一手数据集](https://huggingface.co/datasets/pratikgx/muse-glimmer-15-30b-m5-pro-mac-mini-bench)（M5 Pro 三构建原始数据）
- [tonyd2wild vLLM 配方](https://github.com/tonyd2wild/Muse-Glimmer-1.5-30B-vLLM-2x-RTX3090) · [llama.cpp 配方](https://github.com/tonyd2wild/Muse-Glimmer-1.5-30B-2x-RTX3090)
- 社区档案逐项照录与 caveat：`assets/community/github-2027-01-02/` · `assets/community/github-2027-01-01/` · `assets/community/github-2026-12-31/` · `assets/community/github-2026-12-30/` ·`assets/community/github-2026-12-29/` ·`assets/community/github-2026-12-28/` ·`assets/community/meta-official/` · `assets/community/unsloth/` · `assets/community/pratikgx-apple/` · `assets/community/tonyd2wild-3090/` · `assets/community/github-2026-12-19/` · `assets/community/github-2026-12-19b/` · `assets/community/github-2026-12-20b/` · `assets/community/github-2026-12-20c/`

- 2026-12-19：首图改为三仓共用的「本地量化选型统一基线」（X=GGUF 体积、Y=AA 综合分归一 × 逐档 Top-1 推测跑分，六模型同尺）；新增 19 条 GitHub 社区一手实测（RTX 4090/3090/5090M/V100、DGX Spark 单/双卡、M2 Pro/M1 mini/M5 Ultra、RDNA3/Strix Halo），矩阵 13→32 条。
- 2026-12-19（深夜）：二轮多关键词深挖 GitHub repo/issue/PR + Hugging Face，新增 18 条一手实测——**首次覆盖 Intel Arc（B65/B70）与昇腾 Ascend 950 NPU 平台**，并补 RTX PRO 6000/5000、5090 NVFP4 满 1M、V100 16GB 单卡满血、2×/4×3090 Full BF16、M5 Ultra Helion 等新配置；首图算法同步姊妹仓最新口径（AA 六项分项几何平均）；首屏精简为「一图一说明」三步选型、移除与首图重复的选型全景图。矩阵 32→50 条。
- 2026-12-20：三轮 `pushed:>=12-19` 补扫，新增 15 条一手实测——**首次覆盖 Google TPU v6e-1**，并补 Intel Arc B70 SYCL、CMP 170HX、AMD 8060S/Strix Halo、Windows glimmer-turbo、Mac oMLX/Pulsar、DGX Spark 多会话、2×3090 NVFP4 等；仓库 About（description/topics/homepage）全面改为 Muse Glimmer 1.5 模型与搜索关键词，清除原 27B 遗留。矩阵 50→65 条。
- 2026-12-20：新增交互式首图 `assets/unified/local-quant/interactive.html`（三仓共用一套、各自内嵌本仓数据）——视图①六模型量化对比，点本仓主模型圆点进视图②逐档逐机构保真度选档，可按机构/位宽/体积/保真度筛选、选档表可排序；不同机构只比相对满血保持率。首页首图区文字再精简，静态图降为离线兜底。

- 2026-12-20（四轮）：新增 6 条一手实测（66–71）——RTX PRO 6000 Blackwell 96GB SGLang Wave 11 NVFP4 KV（low 422.9 / high 342.7，64K 预填 13,788）、Apple M5 Max Splax（coding 146.8–161.3、structured 184.1）、DGX Spark SAGE-REXL3 4.38bpw（160.23 tok/s）、Apple M2 Pro 32GB MLX NVFP4 + DFlash-2（10.42→12.70）、Tenstorrent Blackhole p150a TTNN（code 40.21 / 16K 57.97）、Apple M4 Max oQ5e（19.74 gen tps）。矩阵 65→71 条；引擎 5→8（Splax / REXL3 / TTNN）、量化族 7→11、新增 Tenstorrent 平台。

- 2026-12-20（五轮）：再补 4 条社区一手实测（72–75）——RTX 3090 llama.cpp b13413 UD-IQ4_XS + DFlash-2（short_code 576 low / 667 off；98K 预填 6,814）、RTX PRO 6000 Max-Q 96GB TensorFold NVFP4 W4A4 + DFlash-2（中位 75.73→145.86，1.93×；⚠ 自定 pack）、M5 Max 128GB Metal 4 GGUF 服务器（预填 660–960；drafter 下 38–156 代码）、2×RX 7900 XTX INT4 TP2 fork（C++ 130.37 / 韩文 prose 39.30→46.95；128K 57.91/124.92）。矩阵 71→75；引擎 8→10（TensorFold / Metal 4）；量化族 11→12。

> 数据核对时间：2026-12-20。引擎和量化档更新很快，引用数字请以链接原文为准。⚠️ 峰值（短提示 + 投机解码）不等于常规解码速度；聚合吞吐（多并发）不与单流混排；不同机构的保真度参考对象不同（BF16 vs QAT checkpoint），不可横比。
