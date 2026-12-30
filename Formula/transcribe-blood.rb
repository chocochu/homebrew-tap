class TranscribeBlood < Formula
  desc "Local speech recognition on Apple Silicon with Metal"
  homepage "https://github.com/chocochu/transcribe.blood"
  url "https://github.com/chocochu/homebrew-tap/releases/download/transcribe-blood-0.2.0/transcribe-blood-0.2.0-arm64-macos.tar.gz"
  sha256 "e1984275429b67c2aa8b104084649c717342196b033e0a34d82a2f5ea475da02"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  def install
    bin.install "bin/transcribe"
    prefix.install "LICENSE", "licenses"
  end

  def caveats
    <<~EOS
      Transcribe a 16 kHz mono WAV in English
        transcribe -m parakeet recording.wav

      The CLI downloads the model on first use. To see models and sizes, run
        transcribe models list
    EOS
  end

  test do
    assert_match "16 kHz mono WAV", shell_output("#{bin}/transcribe --help")
    models = shell_output("#{bin}/transcribe models list")
    %w[parakeet qwen qwen-hk cohere-nano tinyasr-yue].each { |name| assert_match(/^#{name}\s/, models) }
    system "/usr/bin/codesign", "--verify", "--strict", bin/"transcribe"
  end
end
