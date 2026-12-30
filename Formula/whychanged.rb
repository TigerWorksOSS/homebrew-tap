# frozen_string_literal: true

# Homebrew formula for the WhyChanged CLI.
class Whychanged < Formula
  desc "Local-first CLI that explains what changed since a successful command"
  homepage "https://github.com/TigerWorksOSS/whychanged"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/TigerWorksOSS/whychanged/releases/download/v0.4.0/whychanged-aarch64-apple-darwin.tar.gz"
      sha256 "52c266e2571bdc4f153996fc019fa0d14324fb7bacd01486370719861f003e28"
    else
      url "https://github.com/TigerWorksOSS/whychanged/releases/download/v0.4.0/whychanged-x86_64-apple-darwin.tar.gz"
      sha256 "898a96ef691086316d7a01f670247dc3fe276147f7e92d8081c8529d935b77e4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/TigerWorksOSS/whychanged/releases/download/v0.4.0/whychanged-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b6f2d762c8a57c9e51a756192a7146059c51a0a3bb75fd025254c44078224b3a"
    else
      url "https://github.com/TigerWorksOSS/whychanged/releases/download/v0.4.0/whychanged-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "774301840981ec471051eda6c907050ebdefd2a2f3c972c06ac06c52cc115616"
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
