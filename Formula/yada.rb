class Yada < Formula
  desc "Coding agent for your terminal"
  homepage "https://yada.edgar.co.ke"
  version "0.8.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/edgar4/yada/releases/download/v0.8.0/yada-darwin-arm64.tar.gz"
      sha256 "0ff4ebca620734e4cf4c5e94bdef8c484ddb713c5492a385e378a1fd35bf3e38"
    end
    on_intel do
      url "https://github.com/edgar4/yada/releases/download/v0.8.0/yada-darwin-x64.tar.gz"
      sha256 "6f579c536c78bae3b7fe7f8d20d1b8a6add60947dfdfd2cf38cfed523c0f689e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/edgar4/yada/releases/download/v0.8.0/yada-linux-arm64.tar.gz"
      sha256 "98e9c46c8c6db738a39a8d188da7edafef3bb0fbb6f1cad82f2582d36f44724a"
    end
    on_intel do
      url "https://github.com/edgar4/yada/releases/download/v0.8.0/yada-linux-x64.tar.gz"
      sha256 "f5686aab8b049489a476948207d39d9317dbb9a8c7977272a3c55600f9e1ab03"
    end
  end

  def install
    bin.install "yada"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/yada --version")
  end
end
