# typed: false
# frozen_string_literal: true

class Markkit < Formula
  desc "Convert documents and web pages to clean Markdown for LLMs"
  homepage "https://github.com/everruns/markkit"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/everruns/markkit/releases/download/v0.5.0/markkit-aarch64-apple-darwin.tar.gz"
      sha256 "70994f2da2f7b7d1092c62ef6b286b2d7528ad55af22b9672c59626433224415"
    end
    on_intel do
      url "https://github.com/everruns/markkit/releases/download/v0.5.0/markkit-x86_64-apple-darwin.tar.gz"
      sha256 "93acaf5ee65a215c535a53b8381c3738eeaf9a45bd9d273266a9572b51e4a415"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    on_intel do
      url "https://github.com/everruns/markkit/releases/download/v0.5.0/markkit-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "746cbac5eefc01a1b98db0cd90f08b6ef9bf18bf292501afc50feccfe20dd879"
    end
  end

  conflicts_with "mk", because: "both install an `mk` binary"

  def install
    bin.install "mk", "markkit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mk --version")
    assert_match version.to_s, shell_output("#{bin}/markkit --version")
    assert_equal "# Hi", pipe_output("#{bin}/mk extract -", "<h1>Hi</h1>").strip
  end
end
