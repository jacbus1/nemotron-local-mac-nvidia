# Nemotron 3.5 Local Setup (Mac + NVIDIA)

跨平台本地運行 NVIDIA Nemotron 3.5 模型的指南，優先支持 **Apple Silicon Mac**，同時兼容 NVIDIA GPU。

## 推薦模型（按 64GB 記憶體）

| 模型 | 總參數 / Active | Mac (Ollama MLX / llama.cpp) | NVIDIA | 備註 |
|------|----------------|------------------------------|--------|------|
| **Lightning 30B-A3B** | 30B / 3B | 優先（MLX 標籤） | 優先 | 最好用，Mac 官方支援好 |
| **Bolt E4B** | ~8B / 4B | 優先 | 優先 | 超輕量，對話用 |
| **Bolt 74B-A9B** | 74B / 9B | 可用 llama.cpp + Metal 修正 GGUF | 優先 | Ollama 暫不支援 Mac，但 llama.cpp 可行 |

## Mac (Apple Silicon) 快速開始

### 1. 安裝 Ollama
```bash
brew install ollama
# 或從 https://ollama.com 下載
```

### 2. 運行 Lightning（最推薦）
```bash
ollama run nemotron-3.5-lightning:30b-mlx
```

### 3. 運行 Bolt E4B
```bash
ollama run nemotron-3.5-bolt:e4b
# 或 MLX 版：ollama run nemotron-3.5-bolt:e4b-nvfp4
```

### 4. llama.cpp （更多控制）
```bash
brew install llama.cpp
# Lightning 示例
llama-server -hf ggml-org/NVIDIA-Nemotron-3.5-Lightning-30B-A3B-GGUF:Q4_K_M -c 32768 -ngl 99
```

## NVIDIA GPU 快速開始

```bash
ollama run nemotron-3.5-lightning
# 或
ollama run nemotron-3.5-bolt
```

## 記憶體建議
- **Mac 64GB unified memory**：Lightning Q4/MLX 很舒服，Bolt 74B 低 bit 可試。
- **NVIDIA 64GB VRAM**：Bolt 74B 官方配方完美適配。

## 參考
- NVIDIA 官方 Hugging Face
- Ollama Library
- llama.cpp Metal 支援

## License
此資料庫僅為設定指南，模型權重屬 NVIDIA OpenMDW / Nemotron Open Model License。
