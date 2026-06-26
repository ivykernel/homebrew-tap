class Ivk < Formula
  desc "Ivy Kernel CLI — parallel workspace kernel for AI agents."
  homepage "https://github.com/TemmaTech/ivk"
  version "0.0.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/TemmaTech/ivk/releases/download/v0.0.1/ivk-cli-aarch64-apple-darwin.tar.xz"
      sha256 "5e9c2edd3c41a47365a0963128d21e4d4471a963c105ff00fd0cf67c3d211424"
    end
    if Hardware::CPU.intel?
      url "https://github.com/TemmaTech/ivk/releases/download/v0.0.1/ivk-cli-x86_64-apple-darwin.tar.xz"
      sha256 "0bb374a344857b503f9771bc02e049860226e11af4438a59bfa8532cc0295321"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/TemmaTech/ivk/releases/download/v0.0.1/ivk-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "467db6a637ce67bf6437db18817f3473b364db122aa89e9fd03ed9478e2aa68c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/TemmaTech/ivk/releases/download/v0.0.1/ivk-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "bb09c589a6400563bc4c60c42622029b35cbab32dd6b6365cd8a29dab892deca"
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
    bin.install "ivk" if OS.mac? && Hardware::CPU.arm?
    bin.install "ivk" if OS.mac? && Hardware::CPU.intel?
    bin.install "ivk" if OS.linux? && Hardware::CPU.arm?
    bin.install "ivk" if OS.linux? && Hardware::CPU.intel?

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
