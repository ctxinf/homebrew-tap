class TerminalAichat < Formula
  desc "A cli for AI/LLM chat in terminal. Extremely simple and easy to use. Using OpenAI-compatible `/v1/chat/completion` API"
  homepage "https://github.com/ctxinf/terminal-aichat"
  version "2.5.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/ctxinf/terminal-aichat/releases/download/v2.5.0/terminal-aichat-aarch64-apple-darwin.tar.xz"
      sha256 "c11f42297371fabdf20ba0e82d4c419c17102bf43d1c36e5d7c6490d1b87ebed"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ctxinf/terminal-aichat/releases/download/v2.5.0/terminal-aichat-x86_64-apple-darwin.tar.xz"
      sha256 "5de2b05cb626fc4e4783542e324a04560653c2a878fa46de4af8d69f2e10835f"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/ctxinf/terminal-aichat/releases/download/v2.5.0/terminal-aichat-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "17856f44305bddb62bbc9f9551acd9d987f19de5295031e1743c32b6de2859e9"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ctxinf/terminal-aichat/releases/download/v2.5.0/terminal-aichat-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "e6b42514b70bed51b8343fbb7ee8df0e098937322cac91f48faaa957fdf3edcf"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":              {},
    "aarch64-unknown-linux-gnu":         {},
    "x86_64-apple-darwin":               {},
    "x86_64-pc-windows-gnu":             {},
    "x86_64-unknown-linux-gnu":          {},
    "x86_64-unknown-linux-musl-dynamic": {},
    "x86_64-unknown-linux-musl-static":  {},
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
      bin.install "aichat"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "aichat"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "aichat"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "aichat"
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
