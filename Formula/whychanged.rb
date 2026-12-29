# frozen_string_literal: true

# Homebrew formula for the WhyChanged CLI.
class Whychanged < Formula
  desc "Local-first CLI that explains what changed since a successful command"
  homepage "https://github.com/TigerWorksOSS/whychanged"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/TigerWorksOSS/whychanged/releases/download/v0.3.1/whychanged-aarch64-apple-darwin.tar.gz"
      sha256 "a3da5980dadf23043a97b50fd5c33af774ff8104325444d5f2294af596e3cec6"
    else
      url "https://github.com/TigerWorksOSS/whychanged/releases/download/v0.3.1/whychanged-x86_64-apple-darwin.tar.gz"
      sha256 "0b653f1d584eb43e1e0530b7d3c2212b40551c740f8b72e2422094cfc64edc09"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/TigerWorksOSS/whychanged/releases/download/v0.3.1/whychanged-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "34e3140c42f6f44adfbc38f675c287784a1910082a7600070145c1f6188ce543"
    else
      url "https://github.com/TigerWorksOSS/whychanged/releases/download/v0.3.1/whychanged-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3892f8a04ff590a6500468d8ede2cef284908a3615b60104ce96435e73fe9b74"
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
