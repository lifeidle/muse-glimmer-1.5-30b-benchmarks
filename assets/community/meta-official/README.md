# Meta 官方一手数据（照录）

来源：[官方模型卡](https://huggingface.co/meta-models/Muse-Glimmer-1.5-30B) · [官方博客](https://research.meta.ai/blog/muse-glimmer-1-5) · [GETTING_STARTED.md](https://huggingface.co/meta-models/Muse-Glimmer-1.5-30B/blob/main/GETTING_STARTED.md) · [Muse-Glimmer-1.5-30B-GGUF](https://huggingface.co/meta-models/Muse-Glimmer-1.5-30B-GGUF)

> 全部数字为 Meta Superintelligence Labs 官方发布，2026-12-18。以下为原文照录，标注口径。

## 模型规格

| 项 | 值 |
|---|---|
| 作者 / 发布 | Meta Superintelligence Labs · 2026-12-18 · Apache 2.0 |
| 架构 | Dense Causal Transformer + Perception Encoder |
| 总参数 | ~29.6B（含 ~1.8B ViT-G/14 感知编码器，50 层 / width 1536 / patch 14） |
| 层数 / 隐藏维 | 52 / 6656 |
| 注意力 | GQA 32Q / 2KV（16:1）；3:1 局部/全局（39 滑窗 + 13 全局），滑窗 2048 |
| FFN | SwiGLU，中间维 19,968 |
| 位置编码 | RoPE θ=500,000（仅局部层） |
| 词表 | 202,048（200K BPE + 2,048 特殊 token） |
| 上下文 | 1M+ |
| 模态 | 输入文本+图像+视频 / 输出文本 |
| 知识截止 | 2026-02-28 |

## 官方评测表（5 模型同协议，节选）

| Benchmark | Glimmer 1.5 (xhigh) | Glimmer 1.0 (high) | Inkling 2 Mini | Qwen3.8-27B | Qwen4-35B-A3B |
|---|---:|---:|---:|---:|---:|
| AA Intelligence Index v5.0.2 | **34** | 6 | 20 | 20 | 25 |
| Output tokens per task ↓ | 66.2K | 26.1K | 151.8K | 110.0K | 205.1K |
| AA-Briefcase v1.1 (Elo) | **1547** | 480 | 1263 | 1391 | 1485 |
| GDP.pdf (AA) | **26.8** | 10.0 | 16.8 | 16.4 | 15.6 |
| AutomationBench (AA) | **65.0** | 6.8 | 41.8 | 48.2 | 57.9 |
| Terminal-Bench-Science 0.1 | **18.1** | 0.0 | 1.4 | 0.5 | 5.2 |
| ALE v1.1 pass rate | **39.7** | 13.2 | 20.7 | 24.8 | 28.9 |
| DeepSearchQA | **90.7** | 85.3 | 87.2 | 85.2 | 88.6 |
| DeepSWE v1.1 | **74.1** | 4.4 | 48.2 | 49.1 | 63.0 |
| FrontierCode-AA 2.0 | **26.2** | 1.3 | 15.1 | 14.9 | 16.1 |
| Terminal-Bench 4.1 | **34.9** | 0.5 | 5.6 | 5.6 | 21.2 |
| OSWorld v2.1 | **32.1** | 1.9 | 10.0 | 22.4 | 17.2 |
| ScreenSpot Pro (orig / +Python) | 72.6 / 83.9 | 60.4 / 53.7 | **76.5 / 87.7** | 60.2 / 43.3 | 70.0 / 71.4 |
| Chartography (orig / +Python) | **29.8 / 78.0** | 13.0 / 13.5 | 22.1 / 72.5 | 14.5 / 51.2 | 20.5 / 67.7 |
| VideoMME v2 | **66.0** | 52.3 | 56.6 | 61.1 | 62.8 |
| MMMU Pro | **80** | 74 | 75 | 76 | 76 |
| Omnilingual GAIA (en / non-en) | **84.0 / 73.0** | 73.2 / 62.4 | 72.2 / 59.0 | 72.2 / 61.3 | 78.3 / 63.9 |
| Multiloko (avg EM / gap EM ↓) | 74.9 / 46.4 | 58.9 / 72.4 | 73.1 / 49.2 | 60.7 / 68.8 | **46.3 / 66.0** |
| HLE Diamond | **24.7** | 9.1 | 15.2 | 15.3 | 11.1 |
| AA-Omniscience v1.1 | -5.9 | -32.0 | -9.0 | -6.0 | **2.0** |
| MLCR (AA) | **23.3** | — | — | 22.8 | 5.6 |

17 项中 15 项最优。

## 官方吞吐表（batch=1，decode 用 DFlash-2）

输入长度 128 / 512 / 2K / 8K / 32K / 128K：

| 设备 | Decode tok/s | Prefill tok/s |
|---|---|---|
| RTX 5090 NVFP4 | 258.6 / 258.5 / 254.5 / 245.6 / 226.7 / 162.1 | 4.0K / 10.4K / 12.9K / 11.6K / 10.0K / 6.8K |
| RTX 5090 INT4 | 271.8 / 257.5 / 246.7 / 251.6 / 230.3 / 182.7 | 5.4K / 8.5K / 9.7K / 8.8K / 7.8K / 5.4K |
| A100 | 218.8 / 216.7 / 212.3 / 202.1 / 175.3 / 114.9 | 3.2K / 5.1K / 5.4K / 5.2K / 4.7K / 3.4K |
| AMD MI300X | 160.0 / 159.8 / 144.3 / 134.7 / 117.8 / 81.1 | 2.3K / 2.9K / 3.1K / 2.9K / 2.3K / 1.1K |
| Apple M5 Max | 55.6 / 54.8 / 50.0 / 50.0 / 49.8 / 45.8 | 1.4K / 1.5K / 1.4K / 1.3K / 1.2K / 812 |

> 官方注：Decode 用 DFlash-2，接受率取 reasoning/agentic trace 平均；M5 Max 每步验证 8 token，其他设备 16。MI300X 为 AMD 桌面 GPU 代理。

## 量化与部署

| 方案 | 加速硬件 | 权重+1M KV | 平均精度下降 |
|---|---|---:|---:|
| INT4 (INT4w/INT8a) | Apple M5+ / pre-Blackwell NVIDIA / AMD / Intel / CPU | ~22.1 GiB | 2.0% |
| NVFP4 | NVIDIA Blackwell+（RTX 50 系） | ~21.8 GiB | 1.3% |

> 不含 2.5–3.5 GiB 计算/激活缓冲。24 GiB 卡可跑 512K 上下文或 1M（视觉编码器卸载 CPU）。

硬件档位：24GB（RTX 4090 / RX 7900 XTX / Arc Pro B60）、32GB（Mac M4/M5 / RTX 5090 / Radeon AI PRO R9700 / Arc Pro B70）、80GB H100、96GB RTX PRO 6000、288GB B300、1.1TB 8×H200、2.3TB 8×B300。

## 发布 Artifacts（8 个仓库）

| 仓库 | 格式 | 大小（模型 + 草稿） | 用途 |
|---|---|---|---|
| Muse-Glimmer-1.5-30B-GGUF | GGUF Q4_K + mmproj | 17.4 + 1.9 GB | llama.cpp 推荐 |
| Muse-Glimmer-1.5-30B-NVFP4 + -assistant | ModelOpt safetensors | 17.4 + 1.9 GB | SGLang/vLLM on Blackwell |
| Muse-Glimmer-1.5-30B-ExecuTorch | ExecuTorch | 按目标 | muse-inference |
| Muse-Glimmer-1.5-30B-INT4 + -assistant | packed INT4 | 16.0 + 1.8 GB | 引擎作者 / 自定义转换 |
| Muse-Glimmer-1.5-30B + -assistant | BF16 | 59.6 + 5.5 GB | 全精度参考 |

采样推荐：temperature 1.0 / top_p 0.95 / top_k 64 / reasoning effort xhigh（默认）。
