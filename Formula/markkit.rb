# typed: false
# frozen_string_literal: true

class Markkit < Formula
  desc "Convert documents and web pages to clean Markdown for LLMs"
  homepage "https://github.com/everruns/markkit"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/everruns/markkit/releases/download/v0.4.0/markkit-aarch64-apple-darwin.tar.gz"
      sha256 "9e56ce0136a6b2f5d0862c9681a8266b4c159ed19d2dc171c69d4c83b77fb49a"
    end
    on_intel do
      url "https://github.com/everruns/markkit/releases/download/v0.4.0/markkit-x86_64-apple-darwin.tar.gz"
      sha256 "c5c0c7f3117603d5b36f95582aa766a01f83bce8941bdadbbceda2a96c7d080b"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    on_intel do
      url "https://github.com/everruns/markkit/releases/download/v0.4.0/markkit-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a291ab6bede5f050573d1ff562fd83823c8e3f58ee27a625cf4045c8cfea3eff"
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
