class Yada < Formula
  desc "Coding agent for your terminal"
  homepage "https://yada.edgar.co.ke"
  version "0.11.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/edgar4/yada/releases/download/v0.11.0/yada-darwin-arm64.tar.gz"
      sha256 "faa231dbd23340c6efc509658ac331a4df52f50187226fdacabddee303eb158a"
    end
    on_intel do
      url "https://github.com/edgar4/yada/releases/download/v0.11.0/yada-darwin-x64.tar.gz"
      sha256 "190f9fbc20706fcba3ac1dfbf58507f98ccdb2d4da32d10057ebb636751da848"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/edgar4/yada/releases/download/v0.11.0/yada-linux-arm64.tar.gz"
      sha256 "1d6d0daa5b4b9d917bc4ec2cd271bb6034800f0a72fb58d923ee2486e53af4f4"
    end
    on_intel do
      url "https://github.com/edgar4/yada/releases/download/v0.11.0/yada-linux-x64.tar.gz"
      sha256 "853513fb8bfbd6c0d27c0bc648651011e291f7fc138cfc5346f2a5fbc35cdc74"
    end
  end

  def install
    bin.install "yada"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/yada --version")
  end
end
