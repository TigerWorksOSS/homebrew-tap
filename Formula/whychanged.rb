# frozen_string_literal: true

# Homebrew formula for the WhyChanged CLI.
class Whychanged < Formula
  desc "Local-first CLI that explains what changed since a successful command"
  homepage "https://github.com/TigerWorksOSS/whychanged"
  version "0.1.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/TigerWorksOSS/whychanged/releases/download/v0.1.1/whychanged-aarch64-apple-darwin.tar.gz"
      sha256 "a1bb3c1f43f75710b890f06915a8efe91fe3440a3a18164fc2b50898e9c24a1e"
    else
      url "https://github.com/TigerWorksOSS/whychanged/releases/download/v0.1.1/whychanged-x86_64-apple-darwin.tar.gz"
      sha256 "4a6dec10a05cfef858f4e4a6a51572df3e25c95b3a36e5b675e5399c9ab184c7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/TigerWorksOSS/whychanged/releases/download/v0.1.1/whychanged-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1549b19f2dbab7c6c5dde188374cfe96e03cd62948ab9651ffa9d299f95dfd6f"
    else
      url "https://github.com/TigerWorksOSS/whychanged/releases/download/v0.1.1/whychanged-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4662e86eae5d764f5079d97695366345c95188f6235ef3885fc3d1a48b84bd6a"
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
