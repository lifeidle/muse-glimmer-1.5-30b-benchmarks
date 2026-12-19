# Muse Glimmer 1.5 Benchmarks — Project Summary

## Why this repo

Muse Glimmer 1.5 (Meta Superintelligence Labs, released 2026-12-18, Apache 2.0) is a 30B dense multimodal local model, but its public benchmarks are scattered across the official blog, model card, Unsloth docs, and a few author datasets/GitHub recipes with inconsistent methodology (official throughput / community runs / quantization fidelity / aggregate throughput). Following the same method as sister repos `qwen4-35b-a3b-benchmarks` and `mistral-5-nano-nemochonk-95b-benchmarks`, this repo consolidates "quant x hardware x engine" first-hand benchmarks into one filterable matrix where every row has a first-hand source.

## What's here

- 32 runs (7 official/institutional, 6 community first-hand) / 5 engines / 7 quant families; through 2026-12-19.
- README 10 sections bilingual; BENCHMARKS bilingual per-run matrix; 8 author charts (light/dark); 3 offline interactive pages (decision/matrix3d/hardware-guide); panorama/hardware-map/speed/cross-model charts (light/dark, zh/en).
- 4 first-hand community archives: Meta official, Unsloth, pratikgx M5 Pro, tonyd2wild 2x3090.
- Rebuilt from `qwen4-27b-forecast`; the original 27B forecast content was merged into `qwen4-27b-flash-air-forecast` under `qwen4-27b/`.

## Key findings

1. **Fastest single GPU**: RTX 5090 INT4 + DFlash2, official 271.8 tok/s @128 input, 182.7 @128K; NVFP4 258.6/162.1.
2. **Fastest serving**: 2x RTX 3090 vLLM INT4 TP2, code 553 single / 854 aggregate @C16, 27/28 prompts passed.
3. **1M context via KV quantization**: 13 global layers use q4_1, 1M KV drops from 13.0 GiB to 4.06 GiB.
4. **DFlash-2 gain depends on repetition**: code/tool acceptance 45-61% gives 215-260 tok/s, prose only 12-14%.
5. **Two fidelity rulers**: Unsloth UD 13 tiers vs BF16 GGUF (88.87-98.60% Top-1); QAT weights vs their own QAT checkpoint (UD-Q4_K_XL 99.90% exact) — never mixed.
6. **Mac three builds**: M5 Pro 64GB full 1M KV, llama.cpp Q4_K 18.23 / MLX 4-bit 14.97 / MLX 8-bit 9.83 tok/s @512, all 50/50 quality suite.
7. **Official benchmarks**: AA index v5.0.2 = 34; DeepSWE 74.1; 15 of 17 best-in-class; 66.2K output tokens/task (68% fewer than Qwen4-35B).

## File map

```
README.md / README.en.md            homepage (10 sections)
assets/
  BENCHMARKS.md / .en.md            per-run matrix + first-hand tables
  HANDOFF.md / .en.md               AI handoff
  matrix3d/data.json                runs single source of truth
  matrix3d.html / overview*         offline filter + static overview
  decision/data.json                panorama decision data
  decision.html / panorama*         offline decision + panorama
  decision/speed-by-hardware*       speed chart (zh/en, light/dark)
  decision/hardware-map*            hardware map (zh/en, light/dark)
  decision/cross-model-quality*     cross-model quality chart
  author/*.svg + dark/              8 author charts
  community/{meta-official,unsloth,pratikgx-apple,tonyd2wild-3090}/  first-hand archives
  run-24gb.sh / .ps1                launch scripts
  benchmarks-README.md              contribution template
.workbuddy/tools/                    generators + push/verify scripts
```

## Sources

- [Meta model card](https://huggingface.co/meta-models/Muse-Glimmer-1.5-30B) · [blog](https://research.meta.ai/blog/muse-glimmer-1-5) · [GETTING_STARTED.md](https://huggingface.co/meta-models/Muse-Glimmer-1.5-30B/blob/main/GETTING_STARTED.md)
- [Unsloth docs](https://unsloth.ai/docs/models/muse-glimmer)
- [pratikgx first-hand dataset](https://huggingface.co/datasets/pratikgx/muse-glimmer-15-30b-m5-pro-mac-mini-bench)
- [tonyd2wild vLLM](https://github.com/tonyd2wild/Muse-Glimmer-1.5-30B-vLLM-2x-RTX3090) · [llama.cpp](https://github.com/tonyd2wild/Muse-Glimmer-1.5-30B-2x-RTX3090)

## Status and next steps

- Status: initial version complete and structure aligned with sister repos; 32 runs all traced to first-hand sources.
- Next: add single-card RTX 5090/4090 community first-hand DFlash-2 runs; more providers' per-tier fidelity; re-run official tables after model updates.
