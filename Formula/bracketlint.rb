class Bracketlint < Formula
  desc "A linter and formatter for Django, Jinja, Liquid, Nunjucks and Twig templates"
  homepage "https://feds01.github.io/bracketlint/"
  version "0.4.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/feds01/bracketlint/releases/download/v0.4.0/bracketlint-aarch64-apple-darwin.tar.xz"
      sha256 "a9adcae4832e6881fc270ac74ae810c775002d3779eca5227e13ef52d815bb94"
    end
    if Hardware::CPU.intel?
      url "https://github.com/feds01/bracketlint/releases/download/v0.4.0/bracketlint-x86_64-apple-darwin.tar.xz"
      sha256 "ff429104298f6152cf6e233e25249433d1e8a3a8922e9e2e8fa23698b900dda2"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/feds01/bracketlint/releases/download/v0.4.0/bracketlint-aarch64-unknown-linux-musl.tar.xz"
      sha256 "2ff54da6431d524874f7d04086811714cdf4cb78ea45ec55ac2db5448d214cf6"
    end
    if Hardware::CPU.intel?
      url "https://github.com/feds01/bracketlint/releases/download/v0.4.0/bracketlint-x86_64-unknown-linux-musl.tar.xz"
      sha256 "702c5afd412d9e4e88b646584b5b24c4d8346e82f09c9d8f3f2bc85dac1289bb"
    end
  end
  license "MIT"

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
      bin.install "bracketlint"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "bracketlint"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "bracketlint"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "bracketlint"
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
