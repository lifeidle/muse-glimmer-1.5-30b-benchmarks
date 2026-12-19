# AI 交接文档 — muse-glimmer-1.5-30b-benchmarks

> 本仓由 `qwen4-27b-forecast` 改名重建（2026-12-19），结构与姊妹仓 `qwen4-35b-a3b-benchmarks`、`mistral-5-nano-nemochonk-95b-benchmarks` 一致，仅主模型不同。**所有数据必须逐条溯源到一手**，未发布型号不做数字外推。

## 1. 目标与边界

- 记录 Muse Glimmer 1.5 30B 的「量化 × 硬件 × 引擎」公开实测，中英双语。
- 只收录有一手来源的数字：Meta 官方模型卡/博客、Unsloth 官方文档、pratikgx 一手数据集、tonyd2wild GitHub 配方，以及后续可核验的一手实测。
- 不收聚合站转述、估算站数字、文字外推；单流与聚合吞吐分列，衍生权重标 ⚠️。

## 2. 当前仓库状态

- 32 条实测 / 5 引擎（muse-inference、vLLM、llama.cpp、MLX、Unsloth）/ 7 量化族；截至 2026-12-19。
- README 中英各 10 节；BENCHMARKS 中英；8 张 author 图（明暗双版）；决策页 decision.html、matrix3d.html、hardware-guide.html；全景/硬件速查/速度/跨模型质量图（明暗 + 中英）。
- 4 个社区档案：`community/meta-official/`、`community/unsloth/`、`community/pratikgx-apple/`、`community/tonyd2wild-3090/`。

## 3. 文件职责

| 文件 | 职责 |
|---|---|
| `README.md` / `README.en.md` | 首页：全景图、硬件速查、TL;DR、8 图、10 节正文、来源 |
| `assets/BENCHMARKS.md` / `.en.md` | 逐条实测矩阵（32 条）+ 一手表格照录 + 质量基线 |
| `assets/matrix3d/data.json` | 实测矩阵唯一数据源（meta + records） |
| `assets/decision/data.json` | 全景对决器数据（baseModels + quants + panels） |
| `assets/decision.html` / `matrix3d.html` / `hardware-guide.html` | 离线交互页（内嵌 data.json） |
| `assets/author/*.svg` + `dark/` | 8 张作者图（明暗双版） |
| `assets/community/*/README.md` | 一手来源逐项照录与 caveat |
| `.workbuddy/tools/*.py` | 生成器（纯 stdlib）与推送/校验脚本 |

## 4. 加一条数据的流程

1. 确认来源是一手（GitHub README / HF 模型卡 / 官方博客 / 作者数据集），记录 URL 与日期。
2. 往 `assets/matrix3d/data.json` 的 `records` 追加一行（id 自增），字段照现有行：hardware/hwTier/platform/quantText/quantFamily/bits/engines/engineText/techniques/context/decode/prefill/quality/memory/source/sourceUrl/sourceKind/derivative/lang。
3. 若是新引擎/量化族/技术，同步加进 `meta.engines` / `meta.quantFamilies` / `meta.techniques`。
4. 重跑生成器（见第 6 节），更新 README 与 BENCHMARKS 的计数徽章与表格。
5. 推送前跑 `verify_by_tree.py` 校验链接与字段。

## 5. 明暗主题与配色规则

- 所有图表必须明/暗双版（`dark/` 子目录或 `-dark` 后缀）；README 用 `<picture>` + `prefers-color-scheme` 切换。
- 涨跌无关；速度用绿/蓝，质量用紫，警告/衍生用橙，⚠ 一律标注。
- 图右下角标仓库地址水印。

## 6. 生成器链路（重要，有坑）

```
python .workbuddy/tools/gen_data.py            # 生成 matrix3d/data.json + decision/data.json（初始建仓用，之后手工维护 data.json）
python .workbuddy/tools/gen_author_charts.py    # 8 张 author 图（明暗）
python .workbuddy/tools/gen_panorama_svg.py     # 全景图（明暗）
python .workbuddy/tools/gen_speed_chart.py      # 速度图（明暗 × 中英）
python .workbuddy/tools/gen_hardware_map.py     # 硬件速查地图（读 data.json）
python .workbuddy/tools/gen_matrix3d_overview.py# 三层分类总览（读 data.json）
python .workbuddy/tools/gen_cross_model_quality.py # 跨模型质量图
python .workbuddy/tools/gen_decision_html.py    # decision.html（内嵌 decision/data.json）
python .workbuddy/tools/gen_matrix3d_html.py    # matrix3d.html
python .workbuddy/tools/gen_hardware_guide_html.py # hardware-guide.html
python .workbuddy/tools/gen_hero.py             # hero 横幅
python .workbuddy/tools/svg_to_png.py           # 全部 SVG -> PNG（Edge headless）
```

坑：
- **不要**跑 `gen_matrix3d.py`（Qwen4 仓遗留，会覆盖手工修正的 data.json）。
- 改 `meta.quantFamilies` 后必须重跑 `gen_matrix3d_overview.py` + `gen_matrix3d_html.py` + `svg_to_png.py`（前两者依赖该字段生成图例/筛选器）。
- `svg_to_png.py` 用 Edge headless，约 2 分钟；用 `run_in_background` 跑。

## 7. GitHub 操作方式

- 仓库 `lifeidle/muse-glimmer-1.5-30b-benchmarks`（repo id 1363990024），分支 main。
- 凭据：`C:/Users/chenhua/.config/gh_api_env/lifeidle.env`，绝不回显 token。
- `push_repo.py` 是全量镜像语义：远端有本地无 → DELETE。**合并 PR 后必须先用 contents API 把 PR 新增文件拉到本地，再跑 push_repo.py**，否则会误删。
- 流程：`python .workbuddy/tools/push_repo.py`（dry-run）→ 确认 diff → `--apply`。
- 校验：`python .workbuddy/tools/verify_by_tree.py`（按 git blob SHA 逐字节比对）。

## 8. 已知工具限制

- raw.githubusercontent.com 可能超时，备用 api.github.com contents API（base64）。
- GitHub code search 需更高权限（401）；issues search 可用。
- 该仓由 rename 而来，contents API PUT 可能 307，必要时用 `repositories/1363990024/contents/{path}` 规范路径。

## 9. 本地路径

- 工作目录：`C:/Users/chenhua/Desktop/lifeidle/muse-glimmer-1.5-30b-bench-work/`
- 姊妹仓：`C:/Users/chenhua/Desktop/lifeidle/qwen4-35b-a3b-benchmarks/`、`C:/Users/chenhua/Desktop/lifeidle/mistral5-nano-bench-work/`

## 10. 别做的事

- 不把 Unsloth UD（参考 BF16）与 QAT 精确参考（参考 QAT checkpoint）混在同一条保真度曲线。
- 不把短提示质量套件通过率（50/50）当量化保真度。
- 不把 2×RTX 3090 聚合吞吐当单流速度。
- 不引用聚合站/估算站数字；不编造未发布型号的规格。

## 11. 可继续的方向

- 补 RTX 5090 / 4090 单卡的社区一手 DFlash-2 实测（本仓目前官方表 + 双卡社区为主）。
- 补更多机构（GGUF 转换者）的逐档保真度表。
- 模型更新后重跑 Meta 官方吞吐表与基准表。
