class Pshare < Formula
  desc "PocketShare CLI: share text and files from the terminal"
  homepage "https://github.com/ctxinf/PocketShare"
  version "0.3.1"

  on_macos do
    on_arm do
      url "https://github.com/ctxinf/PocketShare/releases/download/v0.3.1/PocketShare-aarch64-apple-darwin.tar.gz"
      sha256 "b4fdc33992f3914ceadc1b36194d84b00c498cfbd942041c0f591a9e7deb0b9f"
    end
    on_intel do
      url "https://github.com/ctxinf/PocketShare/releases/download/v0.3.1/PocketShare-x86_64-apple-darwin.tar.gz"
      sha256 "df7fb1ea2f693782d97f446bf0b36297946d1cbb49acb57f4d02abaabc03f02d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/ctxinf/PocketShare/releases/download/v0.3.1/PocketShare-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "989a03131fe4aeac73a37e59d32d696cb93aea5f9b3f049c1a116a7f5fa200d0"
    end
    on_intel do
      url "https://github.com/ctxinf/PocketShare/releases/download/v0.3.1/PocketShare-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "32d0ae0fc626e14d81dd52844659b9390f3ff9556c1591e02c14cfff54511096"
    end
  end

  def install
    bin.install "bin/pshare"
  end

  test do
    assert_match "pshare v#{version}", shell_output("#{bin}/pshare --version")
  end
end
