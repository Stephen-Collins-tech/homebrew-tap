class Hotspots < Formula
  desc "Static analysis CLI for TypeScript that computes Local Risk Score (LRS)"
  homepage "https://hotspots.dev"
  version "5.1.0"
  license "MIT"

  on_macos do
    url "https://github.com/Stephen-Collins-tech/hotspots/releases/download/v5.1.0/hotspots-darwin-aarch64.tar.gz"
    sha256 "d19d511d099b938319c3fe1a77544963974b4dc5c7324a77124437feec74b269"
  end

  on_linux do
    on_amd64 do
      url "https://github.com/Stephen-Collins-tech/hotspots/releases/download/v5.1.0/hotspots-linux-x86_64.tar.gz"
      sha256 "3c16dd3c7d139dcb5c7238b06f5cb5c65d6bf7e0ad1f824f3c150ae8a8a6ac74"
    end
  end

  def install
    bin.install "hotspots"
  end

  test do
    system "#{bin}/hotspots", "--version"
  end
end
