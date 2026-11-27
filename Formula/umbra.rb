class Umbra < Formula
  desc "Classify database columns for personal data and render masked views"
  homepage "https://github.com/feds01/umbra"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/feds01/umbra/releases/download/v0.2.0/umbra-0.2.0-darwin-arm64.tar.gz"
      sha256 "8733cb6582693422dcc2d16b8c3817ad007ce14fd74e0ed3c1b94192b6985cbf"
    end
    on_intel do
      url "https://github.com/feds01/umbra/releases/download/v0.2.0/umbra-0.2.0-darwin-amd64.tar.gz"
      sha256 "d88dd295737994c7a2a5384df970e36a7bbed14cb4e442c502863ab0d0adb6c0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/feds01/umbra/releases/download/v0.2.0/umbra-0.2.0-linux-arm64.tar.gz"
      sha256 "a2d77872b65600bdb0e6eb95415149fddb790ed2a8d32382eb88656589e335ab"
    end
    on_intel do
      url "https://github.com/feds01/umbra/releases/download/v0.2.0/umbra-0.2.0-linux-amd64.tar.gz"
      sha256 "77483adcccb0d5f7442b986eda9402df215267f55e229e476c380c4bc84d156b"
    end
  end

  def install
    bin.install "umbra"
  end

  test do
    assert_match "umbra #{version}", shell_output("#{bin}/umbra version")
  end
end
