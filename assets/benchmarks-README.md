# 实测数据贡献模板 — Muse Glimmer 1.5 30B

感谢分享你的实测！请把结果追加到 `assets/matrix3d/data.json` 的 `records` 数组，或在本页按下面表格追加一行并提 Issue / PR。署名与原始数据会一起收录。

## 一手来源要求

- 必须有可核验的一手来源：GitHub README / HF 模型卡 / 作者博客 / 原始日志；记录 URL 与日期。
- 不收聚合站转述、估算站数字、文字外推。
- 单流与聚合吞吐分开；衍生权重（去审查 / 重打包）标 ⚠️ 并单列。
- 不同机构的保真度参考对象不同（BF16 GGUF vs QAT checkpoint），不可横比。

## 记录字段（data.json 一行）

```json
{
  "id": "14",
  "hardware": "RTX 5090 32GB（你的完整配置）",
  "hwTier": "32GB",
  "platform": "NVIDIA",
  "quantText": "INT4 QAT GGUF Q4_K",
  "quantFamily": "INT4-QAT",
  "bits": "4-bit",
  "engines": ["llama.cpp"],
  "engineText": "llama-server b10355, CUDA 13.3",
  "techniques": ["DFlash2", "KV量化"],
  "context": "128/512/2K/8K/32K/128K",
  "decode": "271.8 tok/s @128",
  "prefill": "5.4K tok/s @128",
  "quality": "质量套件 / 针测试 / 草稿接受率",
  "memory": "22.1 GiB 峰值",
  "source": "你的仓库 README（日期）",
  "sourceUrl": "https://github.com/...",
  "sourceKind": "community",
  "derivative": false,
  "lang": "zh"
}
```

## 表格模板（本页追加）

| 硬件 | 引擎 build | 量化 | 上下文 | decode tok/s | prefill tok/s | 显存峰值 | 质量/条件 | 来源 |
|---|---|---|---|---|---|---|---|---|
|  |  |  |  |  |  |  |  |  |

## 附加文件

若数据量大，可在 `assets/community/<你的名字>/` 放 README + 原始日志/CSV，并在主 README 第 10 节来源处链接。

## 提交前自检

- [ ] 数字与来源原文逐条核对一致
- [ ] 单流与聚合分开，未混排
- [ ] 衍生权重标 ⚠️
- [ ] 保真度参考对象已注明
- [ ] 重跑 `gen_matrix3d_overview.py` + `gen_matrix3d_html.py` + `svg_to_png.py`（若改了 quantFamilies）
