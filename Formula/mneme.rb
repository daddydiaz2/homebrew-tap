class Mneme < Formula
  desc "Persistent memory system for AI coding agents. Rust + SQLite + FTS5 + MCP."
  homepage "https://github.com/daddydiaz2/mneme"
  version "0.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/daddydiaz2/mneme/releases/download/v#{version}/mneme-aarch64-apple-darwin"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000" # placeholder
    else
      url "https://github.com/daddydiaz2/mneme/releases/download/v#{version}/mneme-x86_64-apple-darwin"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000" # placeholder
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/daddydiaz2/mneme/releases/download/v#{version}/mneme-aarch64-unknown-linux-gnu"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000" # placeholder
    else
      url "https://github.com/daddydiaz2/mneme/releases/download/v#{version}/mneme-x86_64-unknown-linux-gnu"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000" # placeholder
    end
  end

  depends_on "sqlite" => :optional

  def install
    bin.install Dir["mneme*"].first => "mneme"
  end

  test do
    assert_match "mneme", shell_output("#{bin}/mneme --version")
  end
end
