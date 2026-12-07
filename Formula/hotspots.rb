class Hotspots < Formula
  desc "Static analysis CLI for TypeScript that computes Local Risk Score (LRS)"
  homepage "https://hotspots.dev"
  version "5.3.2"
  license "MIT"

  on_macos do
    url "https://github.com/Stephen-Collins-tech/hotspots/releases/download/v5.3.2/hotspots-darwin-aarch64.tar.gz"
    sha256 "79daa3903df8263592b5741df32bec1ae35c7b1b0540ac9183aa928405b478c8"
  end

  on_linux do
    on_amd64 do
      url "https://github.com/Stephen-Collins-tech/hotspots/releases/download/v5.3.2/hotspots-linux-x86_64.tar.gz"
      sha256 "d53583fe24f0487921a9b095441a99323985ce50b07aa30fa6436cafd8c93174"
    end
  end

  def install
    bin.install "hotspots"
  end

  test do
    system "#{bin}/hotspots", "--version"
  end
end
