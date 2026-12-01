class Hotspots < Formula
  desc "Static analysis CLI for TypeScript that computes Local Risk Score (LRS)"
  homepage "https://hotspots.dev"
  version "5.2.1"
  license "MIT"

  on_macos do
    url "https://github.com/Stephen-Collins-tech/hotspots/releases/download/v5.2.1/hotspots-darwin-aarch64.tar.gz"
    sha256 "4fe65bc149418a5a246f39d86f02e3e6f1bd0fdc6af4e0ac525495f58cf8a97a"
  end

  on_linux do
    on_amd64 do
      url "https://github.com/Stephen-Collins-tech/hotspots/releases/download/v5.2.1/hotspots-linux-x86_64.tar.gz"
      sha256 "a97baaa0aed7a8e9b83558d545240d204a7f17800b92042d546c4cc8678408dd"
    end
  end

  def install
    bin.install "hotspots"
  end

  test do
    system "#{bin}/hotspots", "--version"
  end
end
