class Ivk < Formula
  desc "Ivy Kernel CLI — parallel workspace kernel for AI agents."
  homepage "https://ivykernel.github.io/ivk/"
  version "0.0.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/ivykernel/ivk/releases/download/v0.0.2/ivk-cli-aarch64-apple-darwin.tar.xz"
      sha256 "91fea7502ba74e8ca55dc8d6e19493cfaf152f44e9ba089be8a17927c889aaef"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ivykernel/ivk/releases/download/v0.0.2/ivk-cli-x86_64-apple-darwin.tar.xz"
      sha256 "944d42b10d41bed8f74165957b57aaea8d55608016f373add446424e8dcf1d4a"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/ivykernel/ivk/releases/download/v0.0.2/ivk-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "8a24879ff45fe0e078b45013c72b7d92b349d94ab9d1cb9e3936b90368273f32"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ivykernel/ivk/releases/download/v0.0.2/ivk-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "90091191056a452dfca3eff783d20085c31d5bf482c61311d3e1ca140ef0ac4f"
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
