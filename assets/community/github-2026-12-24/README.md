# 社区一手档案 · 2026-12-24（第九轮，记录 96–105）

| 记录 | 来源 | 硬件 / 引擎 / 量化 | 关键数据 | 备注 |
|---|---|---|---|---|
| 96 | [sunjeewa/Muse-Glimmer-1.5-NVFP4-CMP-170HX-amperegen](https://github.com/sunjeewa/Muse-Glimmer-1.5-NVFP4-CMP-170HX-amperegen) | NVIDIA CMP 170HX / A100 80GB · amperegen v0.4.1 · 官方 NVFP4 + DFlash-2 | 252.33 均值（域均 240.05 几何）；pp512_tg128 632.26 峰值；json 315.75 | mean tau 6.04；内置 /dashboard；兼容 24GB+ 显卡 |
| 97 | [Abdelhayali/strata-v100](https://github.com/Abdelhayali/strata-v100) | NVIDIA Tesla V100-SXM2 16GB · Strata · 3-bit GGUF + DFlash-2 | code 88（官方 Strata 12）；无草稿 36 | Xeon E5-2660 v4 + 64 GB RAM + CUDA 12.9；V100 专用引擎补丁 |
| 98 | [munggae-dev/glimmer-turbo-sm75](https://github.com/munggae-dev/glimmer-turbo-sm75) | NVIDIA TITAN RTX 24GB · glimmer-turbo-sm75 · 官方 INT4 + DFlash2 | 单请求中位 230.2（Ollama llama-server 基线 103.6，2.22×） | 8,192 token 单请求；预热后约 16.7 GiB 显存；RTX 2080 Ti 11 GiB 放不下 |
| 99 | [noobed-max/llama-cpp-t4-glimmer](https://github.com/noobed-max/llama-cpp-t4-glimmer) | 2× NVIDIA Tesla T4 16GB · llama.cpp 补丁 · IQ4_XS + DFlash-2 | 60s 热稳定 97.8（code 76.7 / json 146.6 / math 92.3）；预热 101.8；310K 深上下文 42.2 | 76°C 热稳定；每卡 12.6 GiB；禁用 DFlash-2 CUDA Graphs（接受率 87.7→55.5） |
| 100 | [rafaelkupper/silex](https://github.com/rafaelkupper/silex) | 2× NVIDIA RTX 3090 24GB · silex · 官方 NVFP4 safetensors | coding 325 中位 / 438 峰值；1×3090 为 250（U4xS8）/ 222（无损 NVFP4） | KL 3.0e-5 vs FP32 参考；11,889 token / 38.7 s；同仓 Qwen4 458–491 |
| 101 | [vallejomoratomas-source/muse-glimmer-1.5-rtx5090-cuda](https://github.com/vallejomoratomas-source/muse-glimmer-1.5-rtx5090-cuda) | NVIDIA RTX 5090 32GB · mengine-rtx5090-opt · 官方 NVFP4 + DFlash-2 | coding-turn1 424.4（5.54 tok/rnd）/ turn2 294.1；tg256 821–929 | CUDA 13.5；对比 llama.cpp Q4_K_M 173.9 提速 2.44×；预算 20.58 GiB |
| 102 | [TheMaslowsDilemma/vllm-dual-4070ti](https://github.com/TheMaslowsDilemma/vllm-dual-4070ti) | 2× NVIDIA RTX 4070 Ti 12GB · vLLM + FlashInfer PCIe all-reduce 补丁 · 官方 NVFP4 + DFlash-2 | 单 agent code 191.2（stock 50.6）；4 并发 494.3 聚合（单流不入图） | 双 12GB 卡；词表表在 CPU 内存构建省 2.5 GiB/卡；需 P2P |
| 103 | [jarojarojaro-jaro/enigma-labz](https://github.com/jarojarojaro-jaro/enigma-labz) | AMD Radeon RX 7900 XTX 24GB · Citri · Unsloth UD-Q4_K_XL + DFlash2 | code 202 / prose 98 | 无超频无功耗调校；峰值 23.3 GiB |
| 104 | [NukeTorch/Muse-Glimmer-1.5-30B-INT4](https://github.com/NukeTorch/Muse-Glimmer-1.5-30B-INT4) | Apple M5 Max 128GB · NukeTorch · 官方 INT4 | 40 项编码任务均值 177.3（区间 128–275；同表 144.6 / 99.2 / 78.9） | OpenAI / Anthropic API 兼容；仅使用 Meta 官方权重 |
| 105 | [tomatoespotatoes/xvi](https://github.com/tomatoespotatoes/xvi) | AMD Radeon RX 9070 XT 16GB · XVI · INT4 + DFlash | code 145–154（DFlash）/ prose 77–87（DFlash） | Ryzen 7 5700G + 32 GB RAM；无 Python/框架；默认参数 |
