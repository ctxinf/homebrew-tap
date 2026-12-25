class Pshare < Formula
  desc "PocketShare CLI: share text and files from the terminal"
  homepage "https://github.com/ctxinf/PocketShare"
  version "0.3.2"

  on_macos do
    on_arm do
      url "https://github.com/ctxinf/PocketShare/releases/download/v0.3.2/PocketShare-aarch64-apple-darwin.tar.gz"
      sha256 "9079e34518bd83b7ebef8e04a130c5d5cdee663dec941cb603debd3a67b01bdd"
    end
    on_intel do
      url "https://github.com/ctxinf/PocketShare/releases/download/v0.3.2/PocketShare-x86_64-apple-darwin.tar.gz"
      sha256 "7bc2fe4e8d5a03cea399db5376a945bd506e2554805d11df957072bcf1ef3ff0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/ctxinf/PocketShare/releases/download/v0.3.2/PocketShare-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fe62538912a115a19d2a0dc1a7f00f32624c2e5fe2381cf74a9ccf6b1492f854"
    end
    on_intel do
      url "https://github.com/ctxinf/PocketShare/releases/download/v0.3.2/PocketShare-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6e836ca92b9377c3a54f6aa162b15164cdad1518ed723be845e4fac98eb27a59"
    end
  end

  def install
    bin.install "bin/pshare"
  end

  test do
    assert_match "pshare v#{version}", shell_output("#{bin}/pshare --version")
  end
end
