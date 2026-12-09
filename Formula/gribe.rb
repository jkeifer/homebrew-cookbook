class Gribe < Formula
  desc "Transcribe audio locally on Apple Silicon"
  homepage "https://github.com/jkeifer/transgribe"
  url "https://github.com/jkeifer/transgribe/releases/download/v0.3.0/gribe"
  version "0.3.0"
  sha256 "dcf185a224d6f5c18d5c9c03e7308b445167f4cd4ea96168f0892febd4c2b5da"
  license "MIT"

  depends_on :macos
  depends_on arch: :arm64

  def install
    bin.install "gribe"
    generate_completions_from_executable(bin/"gribe", "--generate-completion-script")
  end

  test do
    assert_match "gribe", shell_output("#{bin}/gribe version")
  end
end
