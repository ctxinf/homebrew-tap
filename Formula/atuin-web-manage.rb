class AtuinWebManage < Formula
  desc "A local web UI for managing atuin shell history"
  homepage "https://github.com/ctxinf/atuin-web-manage"
  version "2.0.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/ctxinf/atuin-web-manage/releases/download/2.0.1/atuin-web-manage-aarch64-apple-darwin.tar.xz"
      sha256 "f8e904ac4df6c57f82d35fd295c1aff4c8412d024237fab0ca210d1483c27c35"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ctxinf/atuin-web-manage/releases/download/2.0.1/atuin-web-manage-x86_64-apple-darwin.tar.xz"
      sha256 "c8cc8086e9e7c914802c5bc599a3baef1e37a29b77315f4e46f36bc7f1da470e"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/ctxinf/atuin-web-manage/releases/download/2.0.1/atuin-web-manage-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "c39aa7596cc92f366864a5723392c442bc474ee51ae3aec335480bdde723b897"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ctxinf/atuin-web-manage/releases/download/2.0.1/atuin-web-manage-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "24673ef11cbcd86cc1001c822526ba9cf46fa9794ed4a2a5f3a3e1156ecfaf3d"
    end
  end
  license any_of: ["MIT", "Apache-2.0"]

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
    "x86_64-unknown-linux-gnu":  {},
  }.freeze

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "atuin-web-manage"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "atuin-web-manage"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "atuin-web-manage"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "atuin-web-manage"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
