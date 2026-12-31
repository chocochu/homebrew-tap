class TranscribeBlood < Formula
  desc "Local speech recognition with Metal on Apple Silicon and CUDA/CPU on Linux"
  homepage "https://github.com/chocochu/transcribe.blood"
  version "0.3.0"
  license "MIT"

  uses_from_macos "curl"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia

    url "https://github.com/chocochu/transcribe.blood/releases/download/v0.3.0/transcribe-blood-0.3.0-arm64-macos.tar.gz"
    sha256 "b2c323ece661ae4db16ed2c85b8cf6385eca2730fbb2d7428cd9fc2941b4c052"
  end

  on_linux do
    depends_on arch: :x86_64

    url "https://github.com/chocochu/transcribe.blood/releases/download/v0.3.0/transcribe-blood-0.3.0-x86_64-linux.tar.gz"
    sha256 "e3dc3ef3eea6ed91442450c65b2618dc1155e94bbd04ebb86f527c4ecd8f9562"
  end

  def install
    bin.install "bin/transcribe"
    prefix.install "LICENSE", "licenses"
  end

  def caveats
    if OS.mac?
      <<~EOS
        Transcribe a 16 kHz mono WAV in English:
          transcribe -m parakeet recording.wav

        The CLI downloads the model on first use. To see models and sizes, run:
          transcribe models list
      EOS
    else
      <<~EOS
        Transcribe a 16 kHz mono WAV with an NVIDIA GPU (compute capability 7.5+):
          transcribe -m parakeet recording.wav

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
    %w[parakeet parakeet-ultra qwen qwen-hk cohere-nano cohere tinyasr-yue tinyasr-en-ru-uk tinyasr-en-es-it-pt silero-vad].each do |name|
      assert_match(/^#{name}\s/, models)
    end
    system "/usr/bin/codesign", "--verify", "--strict", bin/"transcribe" if OS.mac?
  end
end
