# pratikgx — M5 Pro Mac mini 64GB 三构建实测（照录）

来源：[HF 数据集 pratikgx/muse-glimmer-15-30b-m5-pro-mac-mini-bench](https://huggingface.co/datasets/pratikgx/muse-glimmer-15-30b-m5-pro-mac-mini-bench) · Field note `notes/2026-12-18-muse-glimmer-15-30b.md`。实测日期 2026-12-18（Pacific），原始输出/日志/脚本/图表全部公开。

## 硬件与方法

- Apple M5 Pro Mac mini，64 GB 统一内存，307 GB/s 峰值带宽，macOS 27.2.1，AC 供电
- temp 0，reasoning_effort low，生成 256 tokens
- 三构建都加载完整 1,048,576-token KV 缓存（13,390 MiB / 约 13.1 GiB）
- 固定质量套件 v1（Fixed Quality Suite v1）：math 20/20、code 10/10、instruction following 10/10、tool calling 5/5、32K needle recall 5/5

## 三构建结果

| 构建 | 磁盘体积 | 生成 @512 | 生成 @128K | Prefill @16K | Prefill @128K | TTFT @128K | 1M 内存 |
|---|---:|---:|---:|---:|---:|---:|---:|
| llama.cpp 4-bit (INT4 Q4_K GGUF) | 15.686 GB | **18.23** | 12.80 | 321.96 | 234.64 | 559.61 s | 30.029 GB RSS |
| MLX 4-bit (Meta QAD INT4) | 16.506 GB | 14.97 | 12.07 | 285.36 | 231.07 | 567.74 s | 28.851 GB MLX active |
| ⚠️ MLX 8-bit (oQ8e, ~8.98 bpw) | 33.441 GB | 9.83 | 8.61 | **398.12** | **333.39** | **393.49 s** | 43.651 GB MLX active |

- 三构建质量套件均 **50/50**——8-bit 未带来质量提升。
- KV 缓存在三构建上相同：494 MiB @32K、13,390 MiB @1M。
- llama.cpp 4-bit 生成最快；MLX 8-bit prefill 最快，128K 首 token 比 MLX 4-bit 早 174.2 s（393.49 vs 567.74 s）。

## DFlash-2 投机解码（llama.cpp 4-bit）

- 真实视觉核查答案：**71.85 tok/s**（61 generated tokens，75 draft tokens 接受 56 个）
- 固定随机词速度提示：draft 接受仅 10–21%，DFlash-2 仅在 512 context 优于基线（23.45 vs 18.23 tok/s）

> 说明：DFlash-2 收益强依赖提示重复度；视觉核查类高重复提示接受率高，随机词提示几乎无收益。
