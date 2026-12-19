# Qwen4-27B Forecast

> 追踪 Qwen4-27B 的最新公开线索与预期表现 · 权重发布后切换为实测
> 当前阶段：**观察期** · 更新：2026-12-19 · [English](./README_EN.md) · [上一代实测档案](./archive/docs/qwen3.8-benchmark-archive.md)

---

## 🔴 最新消息（倒序 · 最新在最上）

![最新消息网格 · 浅色](./archive/assets/qwen4-news-grid.svg#gh-light-mode-only)
![最新消息网格 · 深色](./archive/assets/qwen4-news-grid-dark.svg#gh-dark-mode-only)

**当前判断（12-19）**：代码支持已就位（transformers v5.26.0），**发布只差权重**。12-18 爆料者 shaun 称 **27B 仍在训练中，能否推出取决于强化学习进展**；并透露 27B **不采用 Engram**、否认 Loop 循环架构——与 12-03 代码里的 GDN+QSA 稠密架构一致。HF 仍无 27B 权重。消息均为爆料/线索级，官方未确认日期。

<details><summary>逐条消息与来源链接（点击展开）</summary>

| 时间 | 消息 | 等级 | 来源 |
|---|---|:---:|---|
| **12-18** | 爆料者 shaun：Qwen4-27B **仍在训练中**，是否推出取决于强化学习阶段进展；另发帖称 27B **不采用 Engram**、否认 Loop 循环架构；同期爆料 3000–4000 亿参数编程专用模型（可能即 `qwen4-coder-plus`，Qwen Code 仓 10-28 代码线索）——非官方声明，架构口径与 12-03 transformers 代码一致，日期未定 | 🟡 | [智猩猩/网易](https://www.163.com/dy/article/LEEI00LJ0556KHRQ.html) |
| **12-09** | QwenLM/open-computer-use PR #9（0.30.0 release，已合并）首次出现 `qwen4-air`：OPCBench macOS 100 任务、57/100 paired、R2 得分 80.47（gpt-6.1-sol 84.74 / deepseek-v4.1-flash 71.72 同场对照）；0.29.0 已用 air 内测，内部至少用了两个 release 周期；HF 无权重、无参数、无公告；后续 PR #10/#11（0.31.0/0.32.0）不再提及 | 🟢 | [PR #9](https://github.com/QwenLM/open-computer-use/pull/9) · [diff 原文](https://github.com/QwenLM/open-computer-use/pull/9/files) |
| **12-10** | r/LocalLLaMA 线程发酵（405+ upvotes）；社区推测 Air 定位 Flash 以下 / 内部代号，**均无官方依据**，不做数字外推 | 🟡 | [MindPattern 汇总](https://mindpattern.ai/f/38225) |
| **12-04 13:30** | 35B-A3B 规格披露：256 专家 / 智能指数 25 / 单任务成本 1/6 / 18GB 可跑；明确首开的是 35B | 🟢 | [智东西](https://news.qq.com/rain/a/20261204A0925T00) |
| **12-04** | HF 官博《Welcome Qwen 4》主打端侧，未提 27B / 参数 / license / 日期 | 🟢 | [HF Blog](https://huggingface.co/blog/qwen4) |
| **12-04** | Transformers v5.26.0 发布，Qwen4 stable，示例 `Qwen/Qwen4-27B` | 🟢 | [Releases](https://github.com/huggingface/transformers/releases) |
| **12-03** | PR #51678 合并，+6977 行，新增两个模型类 | 🟢 | [PR](https://github.com/huggingface/transformers/pull/51678) |
| **12-01** | 三档型号现于 OpenVINO/SGLang/ROCm；27B INT4 测于 Arc Pro B70 | 🟡 | [AlexTech](https://www.alextech.ai/en/news/qwen4-spotted-in-three-variants-across-openvino-sglang-and-rocm) |
| **11-29** | X 称 27B 用 Loop Transformer，事实核查否证 | 🔴 | [BestHub](https://besthub.dev/articles/qwen4-27b-loop-transformer-claim-fact-checking-the-viral-tweet-against-inkling-2-mini-7774071e017e) |
| **11-26** | HF 瑞克摇恶搞页，52 个抢注仓库零权重 | 🔴 | [今日头条](https://www.toutiao.com/article/7712380299459494410) |
| **11-16** | Qwen4-Max 发布，2.4T/71B，仅 API 闭源 | 🟢 | 官方 |
| **10-26** | Intel 内核 PR #22 泄露架构线索，后删 | 🟡 | [虎嗅](https://www.huxiu.com/article/4900440.html) |
| **09-22** | 云栖大会官宣，27B 列为开源档 | 🟢 | 官方 |

</details>

---

## 📊 规格预期：上代 vs Qwen4-27B

![规格对比 · 浅色](./archive/assets/qwen4-spec-compare.svg#gh-light-mode-only)
![规格对比 · 深色](./archive/assets/qwen4-spec-compare-dark.svg#gh-dark-mode-only)

🟢 多模态来自 transformers v5.26.0 官方文档；🟡 架构线索来自 Intel PR #22（注：PR 原文明确无 QSA 权重、未端到端验证）；🔴 上下文与 license 为同代外推。

---

## 📈 发布进度

![进度时间线 · 浅色](./archive/assets/qwen4-timeline-bar.svg#gh-light-mode-only)
![进度时间线 · 深色](./archive/assets/qwen4-timeline-bar-dark.svg#gh-dark-mode-only)

---

## 💾 显存需求

![显存柱状图 · 浅色](./archive/assets/qwen4-vram-bars.svg#gh-light-mode-only)
![显存柱状图 · 深色](./archive/assets/qwen4-vram-bars-dark.svg#gh-dark-mode-only)

**性能线索**（Intel PR #22，8×B70，32K 输入）：TP2 FP8 首 token 延迟 37.41s → 21.84s（-42%）。这是内核优化数据，**非模型质量评测**。

---

## 🎯 观测源（真权重只会从这些地方出）

| 优先级 | 源 | 地址 | 看什么 |
|:---:|---|---|---|
| 1️⃣ | Hugging Face @Qwen | `huggingface.co/Qwen` | 模型卡、权重、license |
| 2️⃣ | 魔搭社区 | `modelscope.cn/organization/Qwen` | 国内镜像、首发 |
| 3️⃣ | GitHub transformers | `github.com/huggingface/transformers` | 新 PR、release |
| 4️⃣ | Qwen 博客 | `qwenlm.github.io/blog` | 官方公告 |
| 5️⃣ | r/LocalLLaMA | — | 社区线索（需验证） |

⚠️ **避坑**：HF 上 52 个 `Qwen4-27B` 仓库全是抢注，零真实权重；「Qwen4-27B-Preview」是瑞克摇恶搞页（跑分清一色 99.9）。

---

## 📚 文档

- [证据日志](./archive/docs/qwen4-evidence-log.md) · [规格推导](./archive/docs/qwen4-spec-expectations.md)
- [Qwen3.8-27B 实测档案](./archive/docs/qwen3.8-benchmark-archive.md)（原仓库 338 行记录）· [English](./archive/docs/qwen3.8-benchmark-archive.en.md)

---

> **免责声明**：聚合公开信息，不对未发布模型做确定性承诺。所有「预期」均标注证据等级，官方发布前请勿据此采购。
