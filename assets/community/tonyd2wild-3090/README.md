# tonyd2wild — 2× RTX 3090 两套配方（照录）

来源：[vLLM 配方](https://github.com/tonyd2wild/Muse-Glimmer-1.5-30B-vLLM-2x-RTX3090) · [llama.cpp 配方](https://github.com/tonyd2wild/Muse-Glimmer-1.5-30B-2x-RTX3090)。均为 2026-12-18 一手实测，非官方。

## 硬件（两套相同）

- 2× RTX 3090 24GB，NVLink pair，每卡 240 W；Ryzen 9 5900X（24 threads）/ 31 GB RAM；Ubuntu 24.04 / driver 580 / CUDA 13.0
- 机器共 4× 3090，另一对卡全程跑另一个模型（不影响被测对）

## 配方 A — vLLM（Meta fractional INT4 + glimmer_q4 插件）

- 权重：Meta Muse-Glimmer-1.5-30B-INT4（fractional_q4，group 256）原样，无重量化；vision tower bf16
- vLLM PR #75696 + glimmer_q4 插件（Triton kernels）+ Triton attn，TP2，NVLink
- DFlash-2 drafter，15 drafts/step；KV int8 per token/head；context 262,144；KV pool 1,683,882 tokens（6.42 个满长请求）
- 采样 Meta 推荐（temp 1.0 / top_p 0.95 / top_k 64），客户端测吞吐含 reasoning token

**Prompt suite（单请求，中位）**

| 场景 | 通过 | tok/s | TTFT |
|---|---:|---:|---:|
| Code | 3/3 | 553 | 0.12 s |
| Tool call | 3/3 | 524 | 0.30 s |
| Math | 3/3 | 304 | 0.12 s |
| SQL | 3/3 | 301 | 0.16 s |
| Image (vision) | 3/3 | 338 | 0.50 s |
| Prose | 3/3 | 129 | 0.12 s |

**并发（chat endpoint，aggregate tok/s）**：code C1 280 / C4 733 / C8 732 / C16 **854**；prose C1 116 / C16 281。
**长 prompt**：8K 3.4 s（2,461 tok/s）/ 32K 15.4 s（2,163）/ 100K 65.7 s（1,568）/ 200K 194.2 s（1,060）。
**质量**：提示套件 27/28 通过（唯一失败是未强制的 json_schema）；8K–200K 针 6/6 命中；VRAM 每卡最高 22.6 / 23.6 GiB。

四档：`fast`（默认）/ `max-context`（KV pool 3,133,785）/ `prefill`（100K 48.1 s = 2,146 tok/s）/ `original`（首版对照）。

## 配方 B — llama.cpp（Q4_K GGUF + 1M 统一 KV 池）

- 权重：Meta INT4 QAT 无损重打包 Q4_K GGUF（15.7 GB）+ mmproj 1.7 GB + DFlash-2 drafter 1.9 GB = 19.2 GB 全套
- llama.cpp master a4e65a86 + PR #35153（vision/video）+ #35154（hybrid SWA KV），build b13492-7a225aee8
- `-c 1048576 -np 8 --kv-unified --kv-unified-per-slot 262144`，8 slots 共享 1M KV 池；单请求上限 262,144
- KV：13 全局层用 `q4_1` 4,160 B/token（1M = 4.06 GiB，f16 则 13.0 GiB）；39 滑窗层 f16 环 ~0.63 GiB

**Decode（单流 DFlash-2 开启）**

| 场景 | run1 / run2 tok/s | 草稿接受率 |
|---|---:|---|
| Tool call | 259 / 260 | 57-61% |
| Code (LRU cache + tests) | 231 / 215 | 45-51% |
| Reasoning (high) | 189 / 189 | 34-38% |
| Prose | 88 / 88 | 12-14% |

3 流聚合 code 320 tok/s（每流 134）。草稿接受按位置：pos1 75% → pos15 8%，平均 3.8 token/step。
**Prefill**：16K 1,652 / 1,647 tok/s（TTFT 10 s）；46,007-token 1,689 tok/s。
**显存**：19,964 + 17,258 MiB（24 GiB 卡）。**质量**：80K 针命中；视觉 OCR→JSON / 形状计数 / 多图、并行/嵌套工具调用通过。
**无 drafter 估算**：作者估约 50–60 tok/s（README 明确为估算，非实测表）。
