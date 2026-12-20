# 社区一手档案 · 2026-12-20（第四轮）

> 来源均为作者公开 GitHub 仓库 README / results JSON，逐条照录、不跨来源混算；并发/聚合数字注明不进单流区间。

| 新记录 | 来源 | 硬件 / 引擎 / 量化 | 关键一手数据 | 备注 |
|---|---|---|---|---|
| 66 | [SSHdotCodes/muse-glimmer-1.5-sm120](https://github.com/SSHdotCodes/muse-glimmer-1.5-sm120) | RTX PRO 6000 Blackwell 96GB · SGLang Wave 11 · Meta NVFP4 QAD + DFlash-2 | c=1 low 422.9 / high 342.7；prefill 13,788 @64K / 12,382 @128K；c=64 聚合 5,877.2（非单流） | NVFP4 unit-global KV；c=1 值含 DFlash-2 接受；固定 2:16/16:8/64:4 |
| 67 | [rioq0w0p/splax](https://github.com/rioq0w0p/splax) | Apple M5 Max 40-core 64GB · Splax v2.1.0 · INT4 Q4_K + DFlash-2 | coding 146.8–161.3 / structured 184.1 / prose 82.0–91.7；8K 142.0；vs Meta 官方 2.64–2.90× | NVFP4 KV 省 45.5% vs INT8；69K needle 100% exact |
| 68 | [vcruz305 SAGE-REXL3 recipe](https://github.com/vcruz305/Meta-Muse-Glimmer-1.5-SAGE-REXL3-recipe) | DGX Spark GB10 128GB · rexl3-serve · SAGE-REXL3 4.38bpw + DFlash-2 4.00bpw | 单流 160.23（wall 157.62）；cold prefill 1,081@2K→894@128K；SixCat 80.83% | SAGE 4.38bpw vs BF16 top-1 95.92% / KLD 0.0290（同仓质量表） |
| 69 | [McStudBacon/mac-llm-limits](https://github.com/McStudBacon/mac-llm-limits) | Apple M2 Pro 32GB · MLX 原生 NVFP4 · DFlash-2（P2） | 基线 10.42 → P2 12.70–12.91；math 17.29–21.23 | 同钟 A/B；math 子集 20/20；非最优引擎，仅作 M2 Pro 边界 |
| 70 | [duycaoxyz/muse-glimmer-1.5-p150a](https://github.com/duycaoxyz/muse-glimmer-1.5-p150a) | Tenstorrent Blackhole p150a 32GB · TTNN v7 · BFP4-GPTQ + DFlash-2 | BFP4-GPTQ 40.21 code / 32.71 prose；INT4 40.95/40.50；16K 57.97；512K 41.37 | 单卡 32GB GDDR6；自定义 DRAM-streaming 内核；接受率与 Path A/B 见原 README |
| 71 | [bhargavms/muse-glimmer-mlx](https://github.com/bhargavms/muse-glimmer-mlx) | Apple M4 Max · mlx-vlm · mogra-ai oQ5e | text 19.74 / image 19.24 / JSON 18.88 gen tps；prompt 175.0/140.6/108.6 | smoke 级；结果 JSON 在 results/；非最优 MLX 引擎 |
