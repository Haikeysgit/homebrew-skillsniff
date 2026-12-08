class Skillsniff < Formula
  desc "Command-line interface for skillsniff"
  homepage "https://github.com/Haikeysgit/skillsniff"
  version "0.1.4"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/Haikeysgit/skillsniff/releases/download/v0.1.4/skillsniff-cli-aarch64-apple-darwin.tar.xz"
      sha256 "d4fc1cf3b24968847ee7b76546d7cf11d025f29242f09bc7c6bc1ff61eb0f201"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Haikeysgit/skillsniff/releases/download/v0.1.4/skillsniff-cli-x86_64-apple-darwin.tar.xz"
      sha256 "6508edd752940defe96a7af16bd0a3351d07b61e27ce8b669772481ceb15fa17"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/Haikeysgit/skillsniff/releases/download/v0.1.4/skillsniff-cli-aarch64-unknown-linux-musl.tar.xz"
      sha256 "8aa4edbd235a31f666dbae6b3a5ff3851095cbe4298fb35a3662cc780fb71971"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Haikeysgit/skillsniff/releases/download/v0.1.4/skillsniff-cli-x86_64-unknown-linux-musl.tar.xz"
      sha256 "e663196f1e06706320c5f7e6f1347760ad22b1eb85bf94d5bc6208ed6d326597"
    end
  end
  license any_of: ["MIT", "Apache-2.0"]

  BINARY_ALIASES = {
    "aarch64-apple-darwin":               {},
    "aarch64-unknown-linux-gnu":          {},
    "aarch64-unknown-linux-musl-dynamic": {},
    "aarch64-unknown-linux-musl-static":  {},
    "x86_64-apple-darwin":                {},
    "x86_64-pc-windows-gnu":              {},
    "x86_64-unknown-linux-gnu":           {},
    "x86_64-unknown-linux-musl-dynamic":  {},
    "x86_64-unknown-linux-musl-static":   {},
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
      bin.install "skillsniff"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "skillsniff"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "skillsniff"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "skillsniff"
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
