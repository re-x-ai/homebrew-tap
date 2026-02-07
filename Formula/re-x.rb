class ReX < Formula
  desc "AI-native regex CLI — Test, validate, explain. Built for coding agents."
  homepage "https://github.com/re-x-ai/re-x"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/re-x-ai/re-x/releases/download/v0.1.0/re-x-darwin-aarch64.tar.gz"
      sha256 "18e5d4dc440d92bdb8d576a1eb1108f28ea54467bf2f5f23f148243b3406f986"
    else
      url "https://github.com/re-x-ai/re-x/releases/download/v0.1.0/re-x-darwin-x86_64.tar.gz"
      sha256 "94b687c39376b5f2f95eef4d500c5b8a6b9305cf0aac9a8b7446ba588c7f2e9a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/re-x-ai/re-x/releases/download/v0.1.0/re-x-linux-aarch64.tar.gz"
      sha256 "8a70739df7c0b60cfa73379e0c8870f7f0cf8f2d6bf8cd06ada409460f23f957"
    else
      url "https://github.com/re-x-ai/re-x/releases/download/v0.1.0/re-x-linux-x86_64.tar.gz"
      sha256 "0c3d6294411f9b6cac5145bca5091dfec1f32b597be0264c5bdbdc57bf0a344e"
    end
  end

  def install
    bin.install "re-x"
  end

  test do
    assert_match "matched", shell_output("#{bin}/re-x test '\\d+' 'hello 123'")
  end
end
