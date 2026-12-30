# typed: false
# frozen_string_literal: true

class Markkit < Formula
  desc "Convert documents and web pages to clean Markdown for LLMs"
  homepage "https://github.com/everruns/markkit"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/everruns/markkit/releases/download/v0.3.5/markkit-aarch64-apple-darwin.tar.gz"
      sha256 "abababababababababababababababababababababababababababababababab"
    end
    on_intel do
      url "https://github.com/everruns/markkit/releases/download/v0.3.5/markkit-x86_64-apple-darwin.tar.gz"
      sha256 "abababababababababababababababababababababababababababababababab"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    on_intel do
      url "https://github.com/everruns/markkit/releases/download/v0.3.5/markkit-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "abababababababababababababababababababababababababababababababab"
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
