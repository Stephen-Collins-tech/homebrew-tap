class Hotspots < Formula
  desc "Static analysis CLI for TypeScript that computes Local Risk Score (LRS)"
  homepage "https://hotspots.dev"
  version "5.3.1"
  license "MIT"

  on_macos do
    url "https://github.com/Stephen-Collins-tech/hotspots/releases/download/v5.3.1/hotspots-darwin-aarch64.tar.gz"
    sha256 "f77b081394d7c05fc489ca599f90e69653b3c5470155671fb4feb9ae4d59b30e"
  end

  on_linux do
    on_amd64 do
      url "https://github.com/Stephen-Collins-tech/hotspots/releases/download/v5.3.1/hotspots-linux-x86_64.tar.gz"
      sha256 "7f19c1fa83faf4aeafb5231caa1c4903c70d85666e4cbc91c15220c9d6bdf1bb"
    end
  end

  def install
    bin.install "hotspots"
  end

  test do
    system "#{bin}/hotspots", "--version"
  end
end
