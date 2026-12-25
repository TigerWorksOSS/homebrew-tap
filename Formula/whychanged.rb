# frozen_string_literal: true

# Homebrew formula for the WhyChanged CLI.
class Whychanged < Formula
  desc "Local-first CLI that explains what changed since a successful command"
  homepage "https://github.com/TigerWorksOSS/whychanged"
  version "0.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/TigerWorksOSS/whychanged/releases/download/v0.2.0/whychanged-aarch64-apple-darwin.tar.gz"
      sha256 "6d7ed5af8bde46e6d8fbb750477a2f517419441f7ab75f4e8ece281456ad7ff7"
    else
      url "https://github.com/TigerWorksOSS/whychanged/releases/download/v0.2.0/whychanged-x86_64-apple-darwin.tar.gz"
      sha256 "89957d08cb3c51d203a596d2b02a7c851b06bb8bd2140d73fd2abe824f4ca64d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/TigerWorksOSS/whychanged/releases/download/v0.2.0/whychanged-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8fcba55138186485b4deb710e9ea254a21b5ea2b53a06b0791de845edea63929"
    else
      url "https://github.com/TigerWorksOSS/whychanged/releases/download/v0.2.0/whychanged-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4e2794e357f70d354dc9d18de447609bde0f6793096b19e3b137b8d68ee487f2"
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
