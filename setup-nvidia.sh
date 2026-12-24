#!/bin/bash
# NVIDIA GPU setup for Nemotron
set -e

echo "Pulling recommended models..."
ollama pull nemotron-3.5-lightning
ollama pull nemotron-3.5-bolt

echo "Done. Run with:"
echo "  ollama run nemotron-3.5-lightning"
echo "  ollama run nemotron-3.5-bolt"
