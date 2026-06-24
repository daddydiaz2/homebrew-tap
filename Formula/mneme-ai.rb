class MnemeAi < Formula
  desc "Ecosystem configurator for AI coding agents with mneme memory"
  homepage "https://github.com/daddydiaz2/mneme-ai"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/daddydiaz2/mneme-ai/releases/download/v#{version}/mneme-ai-aarch64-apple-darwin"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    else
      url "https://github.com/daddydiaz2/mneme-ai/releases/download/v#{version}/mneme-ai-x86_64-apple-darwin"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/daddydiaz2/mneme-ai/releases/download/v#{version}/mneme-ai-aarch64-unknown-linux-gnu"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    else
      url "https://github.com/daddydiaz2/mneme-ai/releases/download/v#{version}/mneme-ai-x86_64-unknown-linux-gnu"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end
  end

  def install
    bin.install Dir["mneme-ai*"].first => "mneme-ai"
  end

  test do
    assert_match "mneme-ai", shell_output("#{bin}/mneme-ai --version")
  end
end
