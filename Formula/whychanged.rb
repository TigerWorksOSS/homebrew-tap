# frozen_string_literal: true

# Homebrew formula for the WhyChanged CLI.
class Whychanged < Formula
  desc "Local-first CLI that explains what changed since a successful command"
  homepage "https://github.com/TigerWorksOSS/whychanged"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/TigerWorksOSS/whychanged/releases/download/v0.3.0/whychanged-aarch64-apple-darwin.tar.gz"
      sha256 "48d56fb23881b19c357b23a7010e5ec45936ef874f557a5d7d234df4962a0eab"
    else
      url "https://github.com/TigerWorksOSS/whychanged/releases/download/v0.3.0/whychanged-x86_64-apple-darwin.tar.gz"
      sha256 "bc71fd4dbce2df45c52dda684c9a62c54092e8185c3a0607d45a4930a34371e9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/TigerWorksOSS/whychanged/releases/download/v0.3.0/whychanged-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ee9e70c5dde42ded05c42fc956fd28e0ce0a0d2911d5e7333cadf6aa17db7ca8"
    else
      url "https://github.com/TigerWorksOSS/whychanged/releases/download/v0.3.0/whychanged-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f5fddaeba408589189a27e4784e63125bf63ebbee531202d3d31b55bfd9e1cc6"
    end
  end

  def install
    bin.install "whychanged"
    doc.install "README.md", "LICENSE"
  end

  test do
    assert_match "Usage:", shell_output("#{bin}/whychanged --help")
    assert_match version.to_s, shell_output("#{bin}/whychanged --version")
  end
end
