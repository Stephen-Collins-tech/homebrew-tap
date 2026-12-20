class Hotspots < Formula
  desc "Static analysis CLI for TypeScript that computes Local Risk Score (LRS)"
  homepage "https://hotspots.dev"
  version "6.0.0"
  license "MIT"

  on_macos do
    url "https://github.com/Stephen-Collins-tech/hotspots/releases/download/v6.0.0/hotspots-darwin-aarch64.tar.gz"
    sha256 "4f18a8e6ef1ea2888c72fe7d8b3e147fd2c516f497c999d8a106070bedfb1f74"
  end

  on_linux do
    on_amd64 do
      url "https://github.com/Stephen-Collins-tech/hotspots/releases/download/v6.0.0/hotspots-linux-x86_64.tar.gz"
      sha256 "113ad5cd22c8c22c62d941e40e0ba35ee1d6f57bdf7cbcaf22e921ec3038d2ad"
    end
  end

  def install
    bin.install "hotspots"
  end

  test do
    system "#{bin}/hotspots", "--version"
  end
end
