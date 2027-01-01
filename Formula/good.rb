class Good < Formula
  desc "Faster golangci-lint fork"
  homepage "https://github.com/feds01/good"
  version "4341"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/feds01/good/releases/download/good-66b52fda82b0/good-66b52fda82b0-darwin-arm64.tar.gz"
      sha256 "4504af1328dfe3dbbaf4cd8c8567f5e04b1b639544bc60cb7bb82c2c482e0aa4"
    end
    on_intel do
      url "https://github.com/feds01/good/releases/download/good-66b52fda82b0/good-66b52fda82b0-darwin-amd64.tar.gz"
      sha256 "8d67024b4b2d496d37e4f5697e6ad7cbcf889251002d94287eb324040f4a7234"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/feds01/good/releases/download/good-66b52fda82b0/good-66b52fda82b0-linux-arm64.tar.gz"
      sha256 "bbafbb89455bea1c00113e529b722cd43caadc204de38bd3bdf100959b06d39c"
    end
    on_intel do
      url "https://github.com/feds01/good/releases/download/good-66b52fda82b0/good-66b52fda82b0-linux-amd64.tar.gz"
      sha256 "4538ad8bdb5a7e96903012d4c8bf567f6efda8695f2902fdadaa2a374066cb54"
    end
  end

  def install
    bin.install "good"
  end

  test do
    assert_match "good-66b52fda82b0", shell_output("#{bin}/good version")
  end
end
