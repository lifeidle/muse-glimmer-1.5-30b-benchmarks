# AI Handoff — muse-glimmer-1.5-30b-benchmarks

> Muse Glimmer 1.5 30B benchmark repo (established 2026-12-19). Structure matches sister repos `qwen4-35b-a3b-benchmarks` and `mistral-5-nano-nemochonk-95b-benchmarks` — only the subject model differs. **Every number must trace to a first-hand source; no numeric extrapolation for unreleased models.**

## 1. Scope

- Index public "quant x hardware x engine" first-hand benchmarks for Muse Glimmer 1.5 30B, bilingual.
- Only first-hand sources: Meta official card/blog, Unsloth docs, pratikgx dataset, tonyd2wild GitHub recipes, plus verifiable future runs.
- No aggregator relays, estimator sites, or text extrapolation; single-stream and aggregate separated; derivative weights marked ⚠️.

## 2. Current state

- 75 runs / 10 engines (muse-inference, vLLM, llama.cpp, MLX, SGLang, Splax, REXL3, TTNN, TensorFold, Metal 4) / 12 quant families; through 2026-12-20.
- README 10 sections bilingual; BENCHMARKS bilingual; 8 author charts (light/dark); decision.html, matrix3d.html, hardware-guide.html; panorama/hardware-map/speed/cross-model charts (light/dark, zh/en).
- Community archives: `community/meta-official/`, `unsloth/`, `pratikgx-apple/`, `tonyd2wild-3090/` + 5 GitHub sweep archives (github-2026-12-19 / 19b / 20 / 20b / 20c).
- Homepage layout (since 2026-12-20): top "three images" (unified quant chart / hardware map / full speed chart, no prose before them) -> tier route table -> single compact small-font detail table (one table, tier column, no horizontal scroll) -> TL;DR and body.
- Homepage layout (since 2026-12-26): top "five images" (unified quant chart / hardware map / full speed chart / HF five-pack showdown / quantization quality at comparable size, no prose before them) -> tier route table -> single compact 124-row detail table -> TL;DR and body. Image 4 answers which local quant pack to pick.


## 3. File responsibilities

| File | Role |
|---|---|
| `README.md` / `README.zh.md` | Homepage: three images, tier table, single detail table, TL;DR, 8 charts, 10 sections, sources |
| `assets/BENCHMARKS.md` / `.en.md` | Per-run matrix (75) + verbatim first-hand tables + quality baseline |
| `assets/matrix3d/data.json` | Single source of truth for runs (meta + records) |
| `assets/decision/data.json` | Panorama decision data (baseModels + quants + panels) |
| `assets/decision.html` / `matrix3d.html` / `hardware-guide.html` | Offline interactive pages (embedded data.json) |
| `assets/author/*.svg` + `dark/` | 8 author charts (light/dark) |
| `assets/community/*/README.md` | Verbatim first-hand tables with caveats |
| `.workbuddy/tools/*.py` | Generators (pure stdlib) and push/verify scripts |

## 4. Adding a run

1. Confirm first-hand source (GitHub README / HF card / official blog / author dataset), record URL and date.
2. Append a row to `assets/matrix3d/data.json` `records` (auto-increment id) using the existing field schema.
3. If a new engine/quant family/technique, add it to `meta.engines` / `meta.quantFamilies` / `meta.techniques`.
4. Re-run generators (section 6), update README/BENCHMARKS counts and tables.
5. Before push run `verify_by_tree.py`.

## 5. Theme and colors

- Every chart needs light/dark pairs; README uses `<picture>` + `prefers-color-scheme`.
- Speed in green/blue, quality in purple, warnings/derivatives in orange, always mark ⚠️.
- Repo URL watermark bottom-right of charts.

## 6. Generator chain (important, gotchas)

```
python .workbuddy/tools/gen_data.py            # initial generation of both data.json only
python .workbuddy/tools/gen_author_charts.py    # 8 author charts
python .workbuddy/tools/gen_panorama_svg.py     # panorama
python .workbuddy/tools/gen_speed_chart.py      # full speed chart (71 single-stream rows from data.json; zh/en x light/dark; 1220x2128)
python .workbuddy/tools/gen_readme_detail.py    # README single compact table (data.json, <sub> + zero-width break points)
python .workbuddy/tools/gen_unified_quant_chart.py # unified first chart (zh; EN via gen_unified_en.py)
python .workbuddy/tools/gen_hardware_map.py     # hardware map (reads data.json)
python .workbuddy/tools/gen_matrix3d_overview.py# taxonomy overview (reads data.json)
python .workbuddy/tools/gen_cross_model_quality.py
python .workbuddy/tools/gen_decision_html.py
python .workbuddy/tools/gen_matrix3d_html.py
python .workbuddy/tools/gen_hardware_guide_html.py
python .workbuddy/tools/gen_hero.py
python .workbuddy/tools/svg_to_png.py           # all SVG -> PNG via Edge headless
```

Gotchas:
- **Never** run `gen_matrix3d.py` (Qwen4 leftover, overwrites manually corrected data.json).
- After changing `meta.quantFamilies`, re-run `gen_matrix3d_overview.py` + `gen_matrix3d_html.py` + `svg_to_png.py`.
- `svg_to_png.py` uses Edge headless, ~2 min; run in background. Speed-chart PNGs are large; after rendering convert to 256-colour palette PNG (~320 KB).
- Unified first chart watermark = full repo name (`github.com/lifeidle/muse-glimmer-1.5-30b-benchmarks`), never the `*-benchmarks` wildcard.
- README detail table must stay single-table + `<sub>` + zero-width break points (`gen_readme_detail.py`); otherwise 7 columns trigger a horizontal scrollbar on GitHub.

## 7. GitHub operations

- Repo `lifeidle/muse-glimmer-1.5-30b-benchmarks` (id 1363990024), branch main.
- Credentials: `C:/Users/chenhua/.config/gh_api_env/lifeidle.env`, never echo token.
- `push_repo.py` is full-mirror: remote-but-not-local → DELETE. **After merging a PR, fetch new files via contents API locally first**, else push_repo.py deletes them.
- Flow: `python .workbuddy/tools/push_repo.py` (dry-run) → review → `--apply`.
- Verify: `python .workbuddy/tools/verify_by_tree.py` (byte-exact git blob SHA).

## 8. Known tool limits

- raw.githubusercontent.com may time out; fallback api.github.com contents API (base64).
- GitHub code search needs higher permission (401); issues search works.
- Repo came from rename; contents API PUT may 307 — use `repositories/1363990024/contents/{path}` if needed.

## 9. Local paths

- Work dir: `C:/Users/chenhua/Desktop/lifeidle/muse-glimmer-1.5-30b-bench-work/`
- Sister repos: `C:/Users/chenhua/Desktop/lifeidle/qwen4-35b-a3b-benchmarks/`, `C:/Users/chenhua/Desktop/lifeidle/mistral5-nano-bench-work/`

## 10. Don't

- Mix Unsloth UD (BF16 reference) with QAT exact reference on one fidelity curve.
- Treat short-prompt quality suite pass rate (50/50) as quantization fidelity.
- Treat 2x RTX 3090 aggregate throughput as single-stream speed.
- Cite aggregator/estimator numbers; fabricate specs for unreleased models.

## 11. Next directions

- Add single-card RTX 5090 / 4090 community first-hand DFlash-2 runs (currently official table + dual-card community).
- Add more providers' per-tier fidelity tables.
- Re-run Meta official throughput/benchmark tables after model updates.

- `assets/unified/quality/hf-five-pack-compare*.{svg,png}` + `hf-five-pack-data.json`: **homepage image #4** (zh/en x light/dark); generator `.workbuddy/tools/gen_five_pack_chart.py`, built from three first-hand HF model cards (meta-models NVFP4, florian862-art STQ-Basalt, nerkyor Coder393-EfficientThink). Base-weight packs share basalt-bench KLD/Top-1/PPL-Ratio; Coder393 packs use the separate 798-item suite - KLD is never subtracted across groups, and speeds from different devices are never cross-compared.
