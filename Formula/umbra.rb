class Umbra < Formula
  desc "Classify database columns for personal data and render masked views"
  homepage "https://github.com/feds01/umbra"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/feds01/umbra/releases/download/v0.1.0/umbra-0.1.0-darwin-arm64.tar.gz"
      sha256 "7cf9b88660dc44858c0599ef230745932f5b570e4a0bc5fd6f1c5c7d64460dc1"
    end
    on_intel do
      url "https://github.com/feds01/umbra/releases/download/v0.1.0/umbra-0.1.0-darwin-amd64.tar.gz"
      sha256 "af0ea92643f955075611ee2dddc50cd433c60b7f4fba7a62f2101dd5480dc8d1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/feds01/umbra/releases/download/v0.1.0/umbra-0.1.0-linux-arm64.tar.gz"
      sha256 "ea3ee508707a7b6db07e3a805f7874ec32d7a7e48941fa20451e42f026a92a66"
    end
    on_intel do
      url "https://github.com/feds01/umbra/releases/download/v0.1.0/umbra-0.1.0-linux-amd64.tar.gz"
      sha256 "aba9669d119ca85bf18a475ca94edef46c42908765bedf7b7045b61a030c2c31"
    end
  end

  def install
    bin.install "umbra"
  end

  test do
    assert_match "umbra #{version}", shell_output("#{bin}/umbra version")
  end
end
