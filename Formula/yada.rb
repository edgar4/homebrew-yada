class Yada < Formula
  desc "Coding agent for your terminal"
  homepage "https://yada.edgar.co.ke"
  version "0.10.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/edgar4/yada/releases/download/v0.10.0/yada-darwin-arm64.tar.gz"
      sha256 "c6ee4389fe0847180c18255d180f07b60d27e256aae621e9115ecddfe7a99a30"
    end
    on_intel do
      url "https://github.com/edgar4/yada/releases/download/v0.10.0/yada-darwin-x64.tar.gz"
      sha256 "7e38a4f9254f6b98e40545b45b1256a7b3725242d8c418a0d3cd30d82c6feb8d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/edgar4/yada/releases/download/v0.10.0/yada-linux-arm64.tar.gz"
      sha256 "762084ab4bd55b6cab87ec3f9277bc90c994b7aae0a0da7606a1aed301daff65"
    end
    on_intel do
      url "https://github.com/edgar4/yada/releases/download/v0.10.0/yada-linux-x64.tar.gz"
      sha256 "d32014ee062c24f3ff57a04a6c359fd84d64cb6ac658458be25aff8c8af1e3d6"
    end
  end

  def install
    bin.install "yada"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/yada --version")
  end
end
