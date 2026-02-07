class ReX < Formula
  desc "AI-native regex CLI — Test, validate, explain. Built for coding agents."
  homepage "https://github.com/re-x-ai/re-x"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/re-x-ai/re-x/releases/download/v0.1.0/re-x-darwin-aarch64.tar.gz"
      sha256 "PLACEHOLDER"
    else
      url "https://github.com/re-x-ai/re-x/releases/download/v0.1.0/re-x-darwin-x86_64.tar.gz"
      sha256 "PLACEHOLDER"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/re-x-ai/re-x/releases/download/v0.1.0/re-x-linux-aarch64.tar.gz"
      sha256 "PLACEHOLDER"
    else
      url "https://github.com/re-x-ai/re-x/releases/download/v0.1.0/re-x-linux-x86_64.tar.gz"
      sha256 "PLACEHOLDER"
    end
  end

  def install
    bin.install "re-x"
  end

  test do
    assert_match "matched", shell_output("#{bin}/re-x test '\\d+' 'hello 123'")
  end
end
