# frozen_string_literal: true

# Homebrew formula for the WhyChanged CLI.
class Whychanged < Formula
  desc "Local-first CLI that explains what changed since a successful command"
  homepage "https://github.com/TigerWorksOSS/whychanged"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/TigerWorksOSS/whychanged/releases/download/v0.1.0/whychanged-aarch64-apple-darwin.tar.gz"
      sha256 "a216e6a1987c1d4a1e3f701d873ee05c087e2a26cb2e6db397c864107543f8f7"
    else
      url "https://github.com/TigerWorksOSS/whychanged/releases/download/v0.1.0/whychanged-x86_64-apple-darwin.tar.gz"
      sha256 "776d3076f3c114527bda222ec50e7d1db79d266063651ae6584000b1691dd2d5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/TigerWorksOSS/whychanged/releases/download/v0.1.0/whychanged-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b4b4bae11eb47bfb1bd6aecb755dfe27cca0831c55ad5f95b087e297354b4e28"
    else
      url "https://github.com/TigerWorksOSS/whychanged/releases/download/v0.1.0/whychanged-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7dc605cf08a90ea08113171f7d39e8fe23b73e01ac1a554e3283e7050661dfc6"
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
