# typed: false
# frozen_string_literal: true

class Bashkit < Formula
  desc "Virtual bash interpreter with sandboxed execution"
  homepage "https://github.com/everruns/bashkit"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/everruns/bashkit/releases/download/v0.25.0/bashkit-aarch64-apple-darwin.tar.gz"
      sha256 "61f52971d46980113f350b858be63d69f1b8937b29f1bac5cc9b181505732407"
    else
      url "https://github.com/everruns/bashkit/releases/download/v0.25.0/bashkit-x86_64-apple-darwin.tar.gz"
      sha256 "59fe5cd6f72ac3c8ab5cd2f7d5ac135ad63e0251b3d171eb64fcf924fbcd580e"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/everruns/bashkit/releases/download/v0.25.0/bashkit-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "1e53d77a1681abb55eb167f13f183b8e4f25b817f8870c923732a6ecdad8d17b"
  end

  def install
    bin.install "bashkit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bashkit --version")
  end
end
