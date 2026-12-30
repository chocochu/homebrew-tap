class TranscribeBlood < Formula
  desc "Local speech recognition on Apple Silicon with Metal"
  homepage "https://github.com/chocochu/transcribe.blood"
  url "https://github.com/chocochu/homebrew-tap/releases/download/transcribe-blood-0.1.1/transcribe-blood-0.1.1-arm64-macos.tar.gz"
  sha256 "eea533573f78e21020a2150a9d35902498c3c689eb8607391749d430e982a01e"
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
    %w[parakeet qwen qwen-hk].each { |name| assert_match(/^#{name}\s/, models) }
    system "/usr/bin/codesign", "--verify", "--strict", bin/"transcribe"
  end
end
