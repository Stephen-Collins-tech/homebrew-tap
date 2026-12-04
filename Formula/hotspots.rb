class Hotspots < Formula
  desc "Static analysis CLI for TypeScript that computes Local Risk Score (LRS)"
  homepage "https://hotspots.dev"
  version "5.3.0"
  license "MIT"

  on_macos do
    url "https://github.com/Stephen-Collins-tech/hotspots/releases/download/v5.3.0/hotspots-darwin-aarch64.tar.gz"
    sha256 "835be154183a6508481f2cd148450e5d6c35ad6755c5636653921f0bbfc1b6e5"
  end

  on_linux do
    on_amd64 do
      url "https://github.com/Stephen-Collins-tech/hotspots/releases/download/v5.3.0/hotspots-linux-x86_64.tar.gz"
      sha256 "380e40e81553beb4d89c8b9265954e7991386c5461266a340b6f8e8e81f3b7d3"
    end
  end

  def install
    bin.install "hotspots"
  end

  test do
    system "#{bin}/hotspots", "--version"
  end
end
