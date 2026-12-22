class Hotspots < Formula
  desc "Static analysis CLI for TypeScript that computes Local Risk Score (LRS)"
  homepage "https://hotspots.dev"
  version "6.1.0"
  license "MIT"

  on_macos do
    url "https://github.com/Stephen-Collins-tech/hotspots/releases/download/v6.1.0/hotspots-darwin-aarch64.tar.gz"
    sha256 "95730be816a99226389ca670a11cc4ea4ba602dccd15780041ebe89985f9f76e"
  end

  on_linux do
    on_amd64 do
      url "https://github.com/Stephen-Collins-tech/hotspots/releases/download/v6.1.0/hotspots-linux-x86_64.tar.gz"
      sha256 "c44d673b7731ef4d808295f1e013e5d40e16ec16bdf925602ff949e4915edd38"
    end
  end

  def install
    bin.install "hotspots"
  end

  test do
    system "#{bin}/hotspots", "--version"
  end
end
