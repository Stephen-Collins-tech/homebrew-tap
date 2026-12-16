class Hotspots < Formula
  desc "Static analysis CLI for TypeScript that computes Local Risk Score (LRS)"
  homepage "https://hotspots.dev"
  version "5.4.0"
  license "MIT"

  on_macos do
    url "https://github.com/Stephen-Collins-tech/hotspots/releases/download/v5.4.0/hotspots-darwin-aarch64.tar.gz"
    sha256 "cacbb852413d26a61f287669d89693970fbe79ea5962d8dd0974f89663cd3cf9"
  end

  on_linux do
    on_amd64 do
      url "https://github.com/Stephen-Collins-tech/hotspots/releases/download/v5.4.0/hotspots-linux-x86_64.tar.gz"
      sha256 "ec31ddd966feb6ea70a3a615fece41911fc75a74780f1f76d63b38b164d824dd"
    end
  end

  def install
    bin.install "hotspots"
  end

  test do
    system "#{bin}/hotspots", "--version"
  end
end
