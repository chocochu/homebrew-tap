# transcribe.blood for Homebrew

Install the [transcribe.blood](https://github.com/chocochu/transcribe.blood) CLI with [Homebrew](https://brew.sh/) on:

- **Apple Silicon Macs** (macOS 15+, Metal 3.2)
- **Linux x86-64** (NVIDIA CUDA compute capability 7.5+ for GPU models, or CPU-only for TinyASR and Silero VAD)

```sh
brew install chocochu/tap/transcribe-blood
```

Transcribe a 16 kHz mono WAV in English on Apple Silicon or Linux with an NVIDIA GPU:

```sh
transcribe -m parakeet recording.wav
```

Or on any CPU without a GPU:

```sh
transcribe -m tinyasr-en-es-it-pt -l en recording.wav
```

Homebrew installs the CLI only. On first use, `transcribe` downloads the selected model from Hugging Face and verifies its SHA-256 checksum. Later runs work offline. Your audio stays on your machine.

## Choose a model

| Name | Model | Download |
| --- | --- | ---: |
| `parakeet` | [Parakeet Unified English 0.6B](https://huggingface.co/handy-computer/parakeet-unified-en-0.6b-gguf) *(GPU)* | 731 MB |
| `qwen` | [Qwen3-ASR 1.7B multilingual](https://huggingface.co/handy-computer/Qwen3-ASR-1.7B-gguf) *(GPU)* | 2.19 GB |
| `qwen-hk` | [Koelony Qwen3-ASR Cantonese HK v2.1](https://huggingface.co/koelony/Qwen3-ASR-1.7B-Cantonese-HK-GGUF) *(GPU)* | 2.19 GB |
| `parakeet-ultra` | [Parakeet Ultra 0.6B](https://huggingface.co/handy-computer/parakeet-ultra-gguf), 25 European languages *(GPU)* | 740 MB |
| `cohere-nano` | [Cohere Transcribe 2 Nano](https://huggingface.co/handy-computer/cohere-transcribe-2.0-nano-gguf), 14 languages *(GPU)* | 528 MB |
| `cohere` | [Cohere Transcribe 2](https://huggingface.co/handy-computer/cohere-transcribe-2.0-gguf), 14 languages *(GPU)* | 2.35 GB |
| `tinyasr-yue` | [TinyASR](https://huggingface.co/TelegramMessenger/TinyASR) Cantonese *(CPU)* | 41 MB |
| `tinyasr-en-ru-uk` | [TinyASR](https://huggingface.co/TelegramMessenger/TinyASR) English, Russian, Ukrainian *(CPU)* | 35 MB |
| `tinyasr-en-es-it-pt` | [TinyASR](https://huggingface.co/TelegramMessenger/TinyASR) English, Spanish, Italian, Portuguese *(CPU)* | 33 MB |
| `silero-vad` | [Silero VAD v6.2](https://huggingface.co/handy-computer/silero-vad-v6.2-gguf) voice detector *(CPU)* | 1 MB |

## Manage downloads

```sh
transcribe models list
transcribe models pull qwen
transcribe models remove qwen
```

Use `pull` to prepare for offline use. Homebrew upgrades and uninstalls leave cached models in `~/Library/Application Support/transcribe.blood/models` (macOS) or `$XDG_DATA_HOME/transcribe.blood/models` / `~/.local/share/transcribe.blood/models` (Linux).

The [MIT license](LICENSE) covers this tap. Each model has its own terms.
