class TranscribeBlood < Formula
  desc "Local speech recognition with Metal on Apple Silicon and CUDA/CPU on Linux"
  homepage "https://github.com/chocochu/transcribe.blood"
  version "0.4.0"
  license "MIT"

  uses_from_macos "curl"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia

    url "https://github.com/chocochu/transcribe.blood/releases/download/v0.4.0/transcribe-blood-0.4.0-arm64-macos.tar.gz"
    sha256 "6ea304ccd8dd8295f86b9a8b6015afba44769385555f562decdcdc23385dad26"
  end

  on_linux do
    depends_on arch: :x86_64

    url "https://github.com/chocochu/transcribe.blood/releases/download/v0.4.0/transcribe-blood-0.4.0-x86_64-linux.tar.gz"
    sha256 "c7069d2127c051fb2df4a873430ab28d9695ab8606fc1e19e55cb4a1f638b25c"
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
    %w[parakeet parakeet-ultra parakeet-tdt parakeet-tdt-v2 qwen qwen-06b qwen-hk whisper-tiny whisper-base whisper-base-en whisper-small whisper-medium whisper-large-v3-turbo cohere-nano cohere tinyasr-yue tinyasr-en-ru-uk tinyasr-en-es-it-pt tinyasr-fr-de silero-vad].each do |name|
      assert_match(/^#{name}\s/, models)
    end
    system "/usr/bin/codesign", "--verify", "--strict", bin/"transcribe" if OS.mac?
  end
end
