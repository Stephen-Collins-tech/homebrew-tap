class Hotspots < Formula
  desc "Shows which files in a git repository to look at first"
  homepage "https://hotspots.dev"
  version "7.0.2"
  license "MIT"

  on_macos do
    url "https://github.com/Stephen-Collins-tech/hotspots/releases/download/v7.0.2/hotspots-darwin-aarch64.tar.gz"
    sha256 "c2b45167050f593af3bd30a820666a8bf014bb4fa1dee901de42e944c2ec0287"
  end

  on_linux do
    on_amd64 do
      url "https://github.com/Stephen-Collins-tech/hotspots/releases/download/v7.0.2/hotspots-linux-x86_64.tar.gz"
      sha256 "e7e67f3b8aae84811c8af3a16312c0174a1557999d11896e02ff05f3747ca6db"
    end
  end

  def install
    bin.install "hotspots"
  end

  test do
    system "#{bin}/hotspots", "--version"
  end
end
