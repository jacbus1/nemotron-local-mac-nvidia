#!/bin/bash
# Mac Apple Silicon setup for Nemotron
set -e

echo "Installing Ollama if needed..."
if ! command -v ollama &> /dev/null; then
  brew install ollama || echo "Please install Ollama from https://ollama.com"
fi

echo "Pulling recommended models..."
ollama pull nemotron-3.5-lightning:30b-mlx
ollama pull nemotron-3.5-bolt:e4b

echo "Done. Run with:"
echo "  ollama run nemotron-3.5-lightning:30b-mlx"
echo "  ollama run nemotron-3.5-bolt:e4b"
