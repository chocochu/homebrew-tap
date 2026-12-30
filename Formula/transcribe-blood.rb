class TranscribeBlood < Formula
  desc "Local speech recognition on Apple Silicon with Metal"
  homepage "https://github.com/chocochu/homebrew-tap"
  url "https://github.com/chocochu/homebrew-tap/releases/download/transcribe-blood-0.1.0-preview.2/transcribe-blood-0.1.0-preview.2-arm64-macos.tar.gz"
  version "0.1.0-preview.2"
  sha256 "75f7500545b787dac2030c00dc22bc29a8d9563a2ef35b99a76f364c01dc4f8c"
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
