class Hotspots < Formula
  desc "Static analysis CLI for TypeScript that computes Local Risk Score (LRS)"
  homepage "https://hotspots.dev"
  version "5.1.1"
  license "MIT"

  on_macos do
    url "https://github.com/Stephen-Collins-tech/hotspots/releases/download/v5.1.1/hotspots-darwin-aarch64.tar.gz"
    sha256 "74efa750b657a2dc5ccc1ef07f5ffa6f2dd8c8ace044ce13bf7dd14891cb6c58"
  end

  on_linux do
    on_amd64 do
      url "https://github.com/Stephen-Collins-tech/hotspots/releases/download/v5.1.1/hotspots-linux-x86_64.tar.gz"
      sha256 "b46cea0230cfd802b04031fd2039e0664c7c4ee0c4a7374e3be88c0a7650a499"
    end
  end

  def install
    bin.install "hotspots"
  end

  test do
    system "#{bin}/hotspots", "--version"
  end
end
