# typed: false
# frozen_string_literal: true

class Bashkit < Formula
  desc "Virtual bash interpreter with sandboxed execution"
  homepage "https://github.com/everruns/bashkit"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/everruns/bashkit/releases/download/v0.26.0/bashkit-aarch64-apple-darwin.tar.gz"
      sha256 "eca2fd9b65bb1c3d635efbe4943d479b726b85843419f1d276d7178ee2ec8376"
    else
      url "https://github.com/everruns/bashkit/releases/download/v0.26.0/bashkit-x86_64-apple-darwin.tar.gz"
      sha256 "e7784fea8817686659934b546bb422aacfbe3b7ae7888e70cd843e22b15827f7"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    on_intel do
      url "https://github.com/everruns/bashkit/releases/download/v0.26.0/bashkit-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7ac114d0f88589bad3aed8550382867e7c8df0062d4d7b06904b75a4e9219c60"
    end
  end

  def install
    bin.install "bashkit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bashkit --version")
  end
end
