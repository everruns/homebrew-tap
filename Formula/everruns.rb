# typed: false
# frozen_string_literal: true

class Everruns < Formula
  desc "Open-source AI agent platform"
  homepage "https://github.com/everruns/everruns"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/everruns/everruns/releases/download/v0.55.0/everruns-aarch64-apple-darwin.tar.gz"
      sha256 "e8e0c641c88363166b4ae2c21c991d5f2cc348cd27630bbbebd5d452c05caee3"
    else
      url "https://github.com/everruns/everruns/releases/download/v0.55.0/everruns-x86_64-apple-darwin.tar.gz"
      sha256 "5fac3fa4cca6915782df1219bd0fd7bd4abe1edd27be0361bdbc2d39d0b82bd4"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    if Hardware::CPU.arm?
      odie "Linux ARM is not supported by this formula"
    else
      url "https://github.com/everruns/everruns/releases/download/v0.55.0/everruns-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d47a69aaff1201433f27427eba49a677bd27744b351fd6e7ed1e87e34dd41bca"
    end
  end

  def install
    bin.install "everruns"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/everruns --version")
  end
end
