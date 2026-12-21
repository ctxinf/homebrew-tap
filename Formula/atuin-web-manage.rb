class AtuinWebManage < Formula
  desc "A local web UI for managing atuin shell history"
  homepage "https://github.com/ctxinf/atuin-web-manage"
  version "2.0.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/ctxinf/atuin-web-manage/releases/download/2.0.2/atuin-web-manage-aarch64-apple-darwin.tar.xz"
      sha256 "f5f3ee7e01ecccaea66d8300a7196d0733b6af258f12fa14219d5ec4d05c8ac9"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ctxinf/atuin-web-manage/releases/download/2.0.2/atuin-web-manage-x86_64-apple-darwin.tar.xz"
      sha256 "44a3e65aea51f9ea6b924d34b4d3e63638899caae2d0de36772e0e8038bb47ff"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/ctxinf/atuin-web-manage/releases/download/2.0.2/atuin-web-manage-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "2a5dcbe2227a2c1384f36cce334f53ad9d71a85faf8faf02120981222537d9ec"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ctxinf/atuin-web-manage/releases/download/2.0.2/atuin-web-manage-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "82d8ff049f96a3ab500d12efe29418f722a442cfea0b6fbc1e0026c8f3235a81"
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
