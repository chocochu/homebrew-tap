# transcribe.blood for Homebrew

Install the [transcribe.blood](https://github.com/chocochu/transcribe.blood) CLI with [Homebrew](https://brew.sh/) on an Apple Silicon Mac running macOS 15 or later.

```sh
brew install chocochu/tap/transcribe-blood
```

Transcribe a 16 kHz mono WAV in English.

```sh
transcribe -m parakeet recording.wav
```

Homebrew installs the CLI only. On first use, `transcribe` downloads the selected model from Hugging Face and verifies its SHA-256 checksum. Later runs work offline. Your audio stays on your Mac.

## Choose a model

| Name | Model | Download |
| --- | --- | ---: |
| `parakeet` | [Parakeet Unified English 0.6B](https://huggingface.co/handy-computer/parakeet-unified-en-0.6b-gguf) | 731 MB |
| `qwen` | [Qwen3-ASR 1.7B multilingual](https://huggingface.co/handy-computer/Qwen3-ASR-1.7B-gguf) | 2.19 GB |
| `qwen-hk` | [Koelony Qwen3-ASR Cantonese HK v2.1](https://huggingface.co/koelony/Qwen3-ASR-1.7B-Cantonese-HK-GGUF) | 2.19 GB |
| `parakeet-ultra` | [Parakeet Ultra 0.6B](https://huggingface.co/handy-computer/parakeet-ultra-gguf), 25 European languages | 740 MB |
| `cohere-nano` | [Cohere Transcribe 2 Nano](https://huggingface.co/handy-computer/cohere-transcribe-2.0-nano-gguf), 14 languages | 528 MB |
| `cohere` | [Cohere Transcribe 2](https://huggingface.co/handy-computer/cohere-transcribe-2.0-gguf), 14 languages | 2.35 GB |
| `tinyasr-yue` | [TinyASR](https://huggingface.co/TelegramMessenger/TinyASR) Cantonese, on the CPU | 41 MB |
| `tinyasr-en-ru-uk` | [TinyASR](https://huggingface.co/TelegramMessenger/TinyASR) English, Russian, Ukrainian, on the CPU | 35 MB |
| `tinyasr-en-es-it-pt` | [TinyASR](https://huggingface.co/TelegramMessenger/TinyASR) English, Spanish, Italian, Portuguese, on the CPU | 33 MB |

```sh
transcribe -m qwen recording.wav
transcribe -m qwen-hk -l yue recording.wav
transcribe -m tinyasr-en-ru-uk -l en recording.wav
transcribe -m parakeet --live recording.wav
```

`--live` works with `parakeet`, Qwen and TinyASR. It replays a file at speaking speed and prints replaceable previews to stderr. The final transcript goes to stdout. To use a compatible local model without downloading anything, run `transcribe -m ./model.gguf recording.wav`. An existing file named exactly like a model takes precedence.

## Manage downloads

```sh
transcribe models list
transcribe models pull qwen
transcribe models remove qwen
```

Use `pull` to prepare for offline use. It prints the model path. Homebrew upgrades and uninstalls leave models in `~/Library/Application Support/transcribe.blood/models`. To free the space, remove unwanted models before uninstalling the CLI.

The [MIT license](LICENSE) covers this tap. Each model has its own terms.
