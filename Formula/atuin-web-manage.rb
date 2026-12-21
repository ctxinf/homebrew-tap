class AtuinWebManage < Formula
  desc "A local web UI for managing atuin shell history"
  homepage "https://github.com/ctxinf/atuin-web-manage"
  version "2.0.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/ctxinf/atuin-web-manage/releases/download/2.0.0/atuin-web-manage-aarch64-apple-darwin.tar.xz"
      sha256 "72c5f5648e9b4344add1ef972cf8673b4a85fb58e51c66b6e82d51e944dd25af"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ctxinf/atuin-web-manage/releases/download/2.0.0/atuin-web-manage-x86_64-apple-darwin.tar.xz"
      sha256 "430d0936a840a0efab106f52f1a4d1b1c1c039061f43a4f409e20ed5180ccb4e"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/ctxinf/atuin-web-manage/releases/download/2.0.0/atuin-web-manage-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "e48c63388da1898f7a5ae2f6dafa91b217970e3d284ef7e3e38e981a2c88bcf7"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ctxinf/atuin-web-manage/releases/download/2.0.0/atuin-web-manage-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "6cc7e11e867b909b44cb70094348e78429b492af147db7a16ec3e4444395f105"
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
