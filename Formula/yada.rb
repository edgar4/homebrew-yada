class Yada < Formula
  desc "Coding agent for your terminal"
  homepage "https://yada.edgar.co.ke"
  version "0.10.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/edgar4/yada/releases/download/v0.10.1/yada-darwin-arm64.tar.gz"
      sha256 "0d85936b27895d02ad7d9c8d8af64b6d60f51526c0444d9ab8749c34d173ea34"
    end
    on_intel do
      url "https://github.com/edgar4/yada/releases/download/v0.10.1/yada-darwin-x64.tar.gz"
      sha256 "a18051e8783598df4ac7443bd8718a2cabf352687827d47c45222eb642a52d00"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/edgar4/yada/releases/download/v0.10.1/yada-linux-arm64.tar.gz"
      sha256 "7b49ab3083b9f1096786de32b18f76170b615dbce638e3591a6719f74a997cbb"
    end
    on_intel do
      url "https://github.com/edgar4/yada/releases/download/v0.10.1/yada-linux-x64.tar.gz"
      sha256 "8e8e91647deab3a8e80cc23a6b4e55ae9e6e9cf696c4fa024cd731bf812cbcd6"
    end
  end

  def install
    bin.install "yada"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/yada --version")
  end
end
