class TranscribeBlood < Formula
  desc "Local speech recognition with Metal on Apple Silicon and CUDA/CPU on Linux"
  homepage "https://github.com/chocochu/transcribe.blood"
  version "0.4.1"
  license "MIT"

  uses_from_macos "curl"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia

    url "https://github.com/chocochu/transcribe.blood/releases/download/v0.4.1/transcribe-blood-0.4.1-arm64-macos.tar.gz"
    sha256 "f3434ccf380dddf97d1a06f732545da643cb8fd12340ab07c2deef62ca2ef996"
  end

  on_linux do
    depends_on arch: :x86_64

    url "https://github.com/chocochu/transcribe.blood/releases/download/v0.4.1/transcribe-blood-0.4.1-x86_64-linux.tar.gz"
    sha256 "a0e1c4e202c240ea6aae0b75b5e183d4099148dc62b1e1d7bbc08cf6820a404e"
  end

  def install
    bin.install "bin/transcribe"
    prefix.install "LICENSE", "licenses"
  end

  def caveats
    if OS.mac?
      <<~EOS
        Transcribe a 16 kHz mono WAV in English:
          transcribe -m parakeet-unified-en-0.6b recording.wav

        The CLI downloads the model on first use. To see models and sizes, run:
          transcribe models list
      EOS
    else
      <<~EOS
        Transcribe a 16 kHz mono WAV with an NVIDIA GPU (compute capability 7.5+):
          transcribe -m parakeet-unified-en-0.6b recording.wav

        Or on any CPU without a GPU:
          transcribe -m tinyasr-en-es-it-pt -l en recording.wav

        The CLI downloads the model on first use. To see models and sizes, run:
          transcribe models list
      EOS
    end
  end

  test do
    assert_match "16 kHz mono WAV", shell_output("#{bin}/transcribe --help")
    models = shell_output("#{bin}/transcribe models list")
    %w[parakeet-unified-en-0.6b parakeet-ultra parakeet-tdt-0.6b-v3 parakeet-tdt-0.6b-v2 qwen3-asr-1.7b qwen3-asr-0.6b qwen3-asr-1.7b-cantonese-hk whisper-tiny whisper-base whisper-base.en whisper-small whisper-medium whisper-large-v3-turbo cohere-transcribe-2.0-nano cohere-transcribe-2.0 tinyasr-yue tinyasr-en-ru-uk tinyasr-en-es-it-pt tinyasr-fr-de silero-vad-v6.2].each do |name|
      assert_match(/^#{name}\s/, models)
    end
    system "/usr/bin/codesign", "--verify", "--strict", bin/"transcribe" if OS.mac?
  end
end
