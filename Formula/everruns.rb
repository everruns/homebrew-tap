# typed: false
# frozen_string_literal: true

class Everruns < Formula
  desc "Open-source AI agent platform"
  homepage "https://github.com/everruns/everruns"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/everruns/everruns/releases/download/v0.54.0/everruns-aarch64-apple-darwin.tar.gz"
      sha256 "62d282a6e350e5bc9c0cdf191248bdbb65157aaa46c7ab7a2acad5f0c898cbca"
    else
      url "https://github.com/everruns/everruns/releases/download/v0.54.0/everruns-x86_64-apple-darwin.tar.gz"
      sha256 "d21d11361981951af65615b687b2fa4332e4f2bdc28a5df3134413dd6fc2b3ae"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    if Hardware::CPU.arm?
      odie "Linux ARM is not supported by this formula"
    else
      url "https://github.com/everruns/everruns/releases/download/v0.54.0/everruns-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8fb633ddbd55a2467d4aac80c399d7f934082f500a6a20fa781c90acf69e4715"
    end
  end

  def install
    bin.install "everruns"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/everruns --version")
  end
end
