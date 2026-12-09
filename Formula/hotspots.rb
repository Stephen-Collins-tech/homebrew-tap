class Hotspots < Formula
  desc "Static analysis CLI for TypeScript that computes Local Risk Score (LRS)"
  homepage "https://hotspots.dev"
  version "5.3.3"
  license "MIT"

  on_macos do
    url "https://github.com/Stephen-Collins-tech/hotspots/releases/download/v5.3.3/hotspots-darwin-aarch64.tar.gz"
    sha256 "2451d8312f501caed6306c05c4fe2bbf5ee33b9851de99afbbd18b62fc11fce2"
  end

  on_linux do
    on_amd64 do
      url "https://github.com/Stephen-Collins-tech/hotspots/releases/download/v5.3.3/hotspots-linux-x86_64.tar.gz"
      sha256 "4e62a32eac1ec29ef0e11033eccce286491b50e79732445acec00ca614df816a"
    end
  end

  def install
    bin.install "hotspots"
  end

  test do
    system "#{bin}/hotspots", "--version"
  end
end
