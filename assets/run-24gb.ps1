# Muse Glimmer 1.5 30B — llama.cpp 启动脚本（INT4 QAT GGUF + DFlash-2）
# 环境变量可覆盖：$env:MODEL, MMPROJ, DRAFT, CTX, PORT, NGL, EXTRA
# 需要 llama.cpp b10355+（muse-glimmer 架构）+ PR #35153/#35154（视频/混合 SWA KV）
$ErrorActionPreference = 'Stop'

$MODEL   = if ($env:MODEL)   { $env:MODEL }   else { 'Muse-Glimmer-1.5-30B-INT4-Q4_K.gguf' }
$MMPROJ  = if ($env:MMPROJ)  { $env:MMPROJ }  else { 'mmproj-Muse-Glimmer-1.5-30B-INT4.gguf' }
$DRAFT   = if ($env:DRAFT)   { $env:DRAFT }   else { 'dflash-Muse-Glimmer-1.5-30B-INT4-Q4_K.gguf' }
$CTX     = if ($env:CTX)     { $env:CTX }     else { '131072' }
$PORT    = if ($env:PORT)    { $env:PORT }    else { '8080' }
$NGL     = if ($env:NGL)     { $env:NGL }     else { '99' }
$EXTRA   = if ($env:EXTRA)   { $env:EXTRA }   else { '' }
$SERVER  = if ($env:LLAMA_SERVER) { $env:LLAMA_SERVER } else { '.\llama.cpp\build\bin\llama-server.exe' }

Write-Host "Muse Glimmer 1.5 30B · ctx=$CTX · port=$PORT"

$args = @(
  '-m', $MODEL,
  '--mmproj', $MMPROJ, '--image-max-tokens', '4096',
  '--model-draft', $DRAFT,
  '--spec-type', 'draft-dflash', '--spec-draft-n-max', '15', '-ngld', '999',
  '-ngl', $NGL, '-fa', 'on', '-c', $CTX,
  '--temp', '1.0', '--top-p', '0.95', '--top-k', '64',
  '--host', '0.0.0.0', '--port', $PORT
)
if ($EXTRA) { $args += $EXTRA.Split(' ') }
& $SERVER @args

# 1M 上下文 + 4-bit 全局 KV（多卡/大内存）：
#   $env:CTX='1048576'; $env:EXTRA='-ctk q4_1 -ctv q4_1 --cache-type-k-swa f16 --cache-type-v-swa f16 --split-mode layer'; .\run-24gb.ps1
