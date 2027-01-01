class Umbra < Formula
  desc "Classify database columns for personal data and render masked views"
  homepage "https://github.com/feds01/umbra"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/feds01/umbra/releases/download/v0.3.0/umbra-0.3.0-darwin-arm64.tar.gz"
      sha256 "a157d15bdb1fe17829a1bd2cbbd5e7be18c074e16958e19a45ecc0cdc5922701"
    end
    on_intel do
      url "https://github.com/feds01/umbra/releases/download/v0.3.0/umbra-0.3.0-darwin-amd64.tar.gz"
      sha256 "f187e8f30362f1ac1d324bc3d39c33b662483e3f5db0a51af99c5b66f9b332c5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/feds01/umbra/releases/download/v0.3.0/umbra-0.3.0-linux-arm64.tar.gz"
      sha256 "228b14dce97a462bf2268c2729803a17c9b732c6fe570cfbc58834225f162a04"
    end
    on_intel do
      url "https://github.com/feds01/umbra/releases/download/v0.3.0/umbra-0.3.0-linux-amd64.tar.gz"
      sha256 "fe63f6ee66a6bbb37b4fdae8637df01cbc45201d40ba293693712a75ed963d5b"
    end
  end

  def install
    bin.install "umbra"
  end

  test do
    assert_match "umbra #{version}", shell_output("#{bin}/umbra version")
  end
end
