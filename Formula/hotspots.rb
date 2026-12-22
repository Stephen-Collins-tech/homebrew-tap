class Hotspots < Formula
  desc "Shows which files in a git repository to look at first"
  homepage "https://hotspots.dev"
  version "7.0.0"
  license "MIT"

  on_macos do
    url "https://github.com/Stephen-Collins-tech/hotspots/releases/download/v7.0.0/hotspots-darwin-aarch64.tar.gz"
    sha256 "7ad927d8d3466386295173647367c96b4374b5d2ac2cd936388f2afefe5ff1f5"
  end

  on_linux do
    on_amd64 do
      url "https://github.com/Stephen-Collins-tech/hotspots/releases/download/v7.0.0/hotspots-linux-x86_64.tar.gz"
      sha256 "56310cefde1cfcbd0824decf209805da948942f782ba173369b8fd89a7a78f3c"
    end
  end

  def install
    bin.install "hotspots"
  end

  test do
    system "#{bin}/hotspots", "--version"
  end
end
