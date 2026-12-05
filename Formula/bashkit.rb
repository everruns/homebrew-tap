# typed: false
# frozen_string_literal: true

class Bashkit < Formula
  desc "Virtual bash interpreter with sandboxed execution"
  homepage "https://github.com/everruns/bashkit"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/everruns/bashkit/releases/download/v0.23.0/bashkit-aarch64-apple-darwin.tar.gz"
      sha256 "a31c55ef38da50ee8436b59cd93cd8f2683b77df1ae2215158dca937083214da"
    else
      url "https://github.com/everruns/bashkit/releases/download/v0.23.0/bashkit-x86_64-apple-darwin.tar.gz"
      sha256 "6dc400f87e04e89bb633de6c52cf1b8f63acf71007e13ea6bb3d3c9ec3c68813"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/everruns/bashkit/releases/download/v0.23.0/bashkit-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "cd6b3aa5b9071b54fc3f87ffe3196b4c7e90bae9377131026aaf1e87eca9630a"
  end

  def install
    bin.install "bashkit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bashkit --version")
  end
end
