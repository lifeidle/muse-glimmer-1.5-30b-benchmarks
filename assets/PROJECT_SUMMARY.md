# Muse Glimmer 1.5 Benchmarks — 项目总结

## 为什么做这个仓库

Muse Glimmer 1.5（Meta Superintelligence Labs，2026-12-18 发布，Apache 2.0）是 30B 稠密多模态本地模型，但公开实测散落在官方博客、模型卡、Unsloth 文档和几篇作者数据集/GitHub 配方里，口径不一（官方吞吐 / 社区实测 / 量化保真度 / 聚合吞吐）。本仓按姊妹仓 `qwen4-35b-a3b-benchmarks`、`mistral-5-nano-nemochonk-95b-benchmarks` 的同一方法，把「量化 × 硬件 × 引擎」三维实测汇总成一张可筛选的矩阵，每条都有一手来源。

## 现在有什么

- 13 条实测（7 条官方/机构、6 条社区一手）/ 5 引擎 / 7 量化族；截至 2026-12-19。
- README 中英各 10 节；BENCHMARKS 中英逐条矩阵；8 张作者图（明暗）；three 张离线交互页（decision/matrix3d/hardware-guide）；全景/硬件速查/速度/跨模型质量图（明暗 + 中英）。
- 4 个社区一手档案：Meta 官方、Unsloth、pratikgx M5 Pro、tonyd2wild 2×3090。
- 由 `qwen4-27b-forecast` 改名重建；原 27B forecast 内容已合并进 `qwen4-27b-flash-air-forecast` 仓的 `qwen4-27b/` 子目录。

## 关键结论

1. **单卡最快**：RTX 5090 INT4 + DFlash2，官方 271.8 tok/s @128 输入、182.7 @128K；NVFP4 258.6/162.1。
2. **服务化最快**：2×RTX 3090 vLLM INT4 TP2，code 553 单流 / 854 聚合 @C16，27/28 提示通过。
3. **1M 上下文靠 KV 量化**：13 个全局层用 q4_1，1M KV 从 13.0 GiB 降到 4.06 GiB。
4. **DFlash-2 收益看重复度**：code/tool 接受 45–61% 达 215–260 tok/s，prose 仅 12–14% 接受。
5. **量化保真度两把尺**：Unsloth UD 13 档 vs BF16 GGUF（88.87–98.60% Top-1）；QAT 权重 vs 自身 QAT checkpoint（UD-Q4_K_XL 99.90% 精确）——不可混比。
6. **Mac 三构建**：M5 Pro 64GB 满 1M KV，llama.cpp Q4_K 18.23 / MLX 4-bit 14.97 / MLX 8-bit 9.83 tok/s @512，质量套件均 50/50。
7. **官方基准**：AA 指数 v5.0.2 = 34；DeepSWE 74.1；17 项评测 15 项最优；每任务输出 66.2K token（比 Qwen4-35B 省 68%）。

## 文件地图

```
README.md / README.en.md            首页（10 节）
assets/
  BENCHMARKS.md / .en.md            逐条矩阵 + 一手表格
  HANDOFF.md / .en.md               AI 交接
  matrix3d/data.json                实测矩阵唯一数据源
  matrix3d.html / overview*.svg|png 离线筛选 + 静态总览
  decision/data.json                全景对决器数据
  decision.html / panorama*.svg|png 离线对决 + 全景图
  decision/speed-by-hardware*       速度图（中英明暗）
  decision/hardware-map*            硬件速查地图（中英明暗）
  decision/cross-model-quality*     跨模型质量图
  author/*.svg + dark/              8 张作者图
  community/{meta-official,unsloth,pratikgx-apple,tonyd2wild-3090}/  一手档案
  run-24gb.sh / .ps1                启动脚本
  benchmarks-README.md              实测贡献模板
.workbuddy/tools/                    生成器 + 推送/校验脚本
```

## 数据来源

- [Meta 官方模型卡](https://huggingface.co/meta-models/Muse-Glimmer-1.5-30B) · [博客](https://research.meta.ai/blog/muse-glimmer-1-5) · [GETTING_STARTED.md](https://huggingface.co/meta-models/Muse-Glimmer-1.5-30B/blob/main/GETTING_STARTED.md)
- [Unsloth 官方文档](https://unsloth.ai/docs/models/muse-glimmer)
- [pratikgx 一手数据集](https://huggingface.co/datasets/pratikgx/muse-glimmer-15-30b-m5-pro-mac-mini-bench)
- [tonyd2wild vLLM](https://github.com/tonyd2wild/Muse-Glimmer-1.5-30B-vLLM-2x-RTX3090) · [llama.cpp](https://github.com/tonyd2wild/Muse-Glimmer-1.5-30B-2x-RTX3090)

## 状态与下一步

- 状态：初版完成并与姊妹仓结构对齐，13 条实测全部逐条溯源。
- 下一步：补 RTX 5090/4090 单卡社区一手 DFlash-2 实测；补更多量化机构逐档保真度；模型更新后重跑官方表。
