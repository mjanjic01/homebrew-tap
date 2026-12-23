# scripts/update.sh writes this file. Do not edit it by hand.
class Vestty < Formula
  desc "Draw, write and post to your Vestaboard from the terminal"
  homepage "https://github.com/mjanjic01/vestty"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mjanjic01/vestty/releases/download/v0.1.0/vestty-darwin-arm64.tar.gz"
      sha256 "04eb8d838f6f9b63ef5d5ebf9e57c212c2885f2d5d59a4f16ebd603e7ceba72f"
    end
    on_intel do
      url "https://github.com/mjanjic01/vestty/releases/download/v0.1.0/vestty-darwin-x64.tar.gz"
      sha256 "b0325455878dee1477950b0f1648fc368b2c31514f929b33f3b2d0ed173ed07a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mjanjic01/vestty/releases/download/v0.1.0/vestty-linux-arm64.tar.gz"
      sha256 "8d2ceca727047004c3b4a242ef33e1062ffbfad04e18f0787850ff6e9a1cda2d"
    end
    on_intel do
      url "https://github.com/mjanjic01/vestty/releases/download/v0.1.0/vestty-linux-x64.tar.gz"
      sha256 "67d2a9398c3efcea952ee839217a0e9ee4605549e22b88c9a13eb5d4d3d60347"
    end
  end

  def install
    bin.install "vestty"
    pkgshare.install "third-party-licenses"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/vestty --version")
    assert_match "H E L L O", shell_output("#{bin}/vestty send hello --dry-run")
  end
end
