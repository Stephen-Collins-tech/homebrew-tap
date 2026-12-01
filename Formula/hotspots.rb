class Hotspots < Formula
  desc "Static analysis CLI for TypeScript that computes Local Risk Score (LRS)"
  homepage "https://hotspots.dev"
  version "5.2.0"
  license "MIT"

  on_macos do
    url "https://github.com/Stephen-Collins-tech/hotspots/releases/download/v5.2.0/hotspots-darwin-aarch64.tar.gz"
    sha256 "8a44a4b9498fc76fef0614cf86e9f4c3133cbe11323132b84fb179f0b60ea4a7"
  end

  on_linux do
    on_amd64 do
      url "https://github.com/Stephen-Collins-tech/hotspots/releases/download/v5.2.0/hotspots-linux-x86_64.tar.gz"
      sha256 "add6fbf75d9e87a4f03636b02b08ad101772da9dd48956f33a1ba06ce372f104"
    end
  end

  def install
    bin.install "hotspots"
  end

  test do
    system "#{bin}/hotspots", "--version"
  end
end
