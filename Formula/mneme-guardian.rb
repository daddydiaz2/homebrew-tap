class MnemeGuardian < Formula
  desc "AI code review guardian — provider-agnostic pre-commit reviews with mneme memory"
  homepage "https://github.com/daddydiaz2/mneme-guardian"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/daddydiaz2/mneme-guardian/releases/download/v#{version}/mneme-guardian-aarch64-apple-darwin"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    else
      url "https://github.com/daddydiaz2/mneme-guardian/releases/download/v#{version}/mneme-guardian-x86_64-apple-darwin"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/daddydiaz2/mneme-guardian/releases/download/v#{version}/mneme-guardian-aarch64-unknown-linux-gnu"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    else
      url "https://github.com/daddydiaz2/mneme-guardian/releases/download/v#{version}/mneme-guardian-x86_64-unknown-linux-gnu"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end
  end

  depends_on "mneme" => :optional

  def install
    bin.install Dir["mneme-guardian*"].first => "mneme-g"
  end

  test do
    assert_match "mneme-guardian", shell_output("#{bin}/mneme-g --version")
  end
end
