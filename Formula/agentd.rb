class Agentd < Formula
  desc "Run agents and keep durable sessions over HTTP"
  homepage "https://github.com/everruns/agentd"
  license "MIT"

  on_macos do
    depends_on arch: :arm
    on_arm do
      url "https://github.com/everruns/agentd/releases/download/v0.1.2/agentd-darwin-arm64.tar.gz"
      sha256 "9ec4e7b44b858d12a456198d83d73cd3b9cf8f0224d431f355f87ad2f26df3ae"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/everruns/agentd/releases/download/v0.1.2/agentd-linux-arm64.tar.gz"
      sha256 "559e6cc4c03a77d4817691b2141434caa72f2919a4ba455275ecf9afb2863ed8"
    end
    on_intel do
      url "https://github.com/everruns/agentd/releases/download/v0.1.2/agentd-linux-amd64.tar.gz"
      sha256 "43fdaa57048ad2ddbdb388ff69fa391a2210c730a8aba9585d8307743178b386"
    end
  end

  def install
    bin.install "agentd"
  end

  test do
    assert_equal "agentd #{version}", shell_output("#{bin}/agentd --version").strip
    assert_match "--data", shell_output("#{bin}/agentd serve --help")
  end
end
