class Yada < Formula
  desc "Coding agent for your terminal"
  homepage "https://yada.edgar.co.ke"
  version "0.9.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/edgar4/yada/releases/download/v0.9.0/yada-darwin-arm64.tar.gz"
      sha256 "036682a764f70cd1d3c236763ba6294e224edca9334edc92ec1d7d45cb9c799c"
    end
    on_intel do
      url "https://github.com/edgar4/yada/releases/download/v0.9.0/yada-darwin-x64.tar.gz"
      sha256 "353f86aa91d511efe2d12dfd9ff2ae21b6f439868c8f037149e45190eab7e6b2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/edgar4/yada/releases/download/v0.9.0/yada-linux-arm64.tar.gz"
      sha256 "130340c6024f6081a62a3e46aba0ebc0651c4449f68d1569b78c76ded024c244"
    end
    on_intel do
      url "https://github.com/edgar4/yada/releases/download/v0.9.0/yada-linux-x64.tar.gz"
      sha256 "8c94d4446120d2a4e1e9b3f830d909ceac0a2748608c500b41c68f103878990d"
    end
  end

  def install
    bin.install "yada"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/yada --version")
  end
end
