# typed: false
# frozen_string_literal: true

class Bashkit < Formula
  desc "Virtual bash interpreter with sandboxed execution"
  homepage "https://github.com/everruns/bashkit"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/everruns/bashkit/releases/download/v0.24.0/bashkit-aarch64-apple-darwin.tar.gz"
      sha256 "942f4467b70958e6374dde6b20adfc0f627b7b257f4a1f0d168a0ae4914bd9a6"
    else
      url "https://github.com/everruns/bashkit/releases/download/v0.24.0/bashkit-x86_64-apple-darwin.tar.gz"
      sha256 "921d64e26d15c0605bdc2b2e78fd8172938ad3908cd6c83641a525f39fa8136c"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/everruns/bashkit/releases/download/v0.24.0/bashkit-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "297a3a8b2487fcf63c0dced00c93e89d95e86d9e1c57fa05d7e6e806663fd3ee"
  end

  def install
    bin.install "bashkit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bashkit --version")
  end
end
