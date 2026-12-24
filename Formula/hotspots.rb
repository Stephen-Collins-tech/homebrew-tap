class Hotspots < Formula
  desc "Shows which files in a git repository to look at first"
  homepage "https://hotspots.dev"
  version "7.0.1"
  license "MIT"

  on_macos do
    url "https://github.com/Stephen-Collins-tech/hotspots/releases/download/v7.0.1/hotspots-darwin-aarch64.tar.gz"
    sha256 "71ba3f4e57eb8d47becbd7d7ab10904ec3149991ff8ba5578c412f239fe79fd6"
  end

  on_linux do
    on_amd64 do
      url "https://github.com/Stephen-Collins-tech/hotspots/releases/download/v7.0.1/hotspots-linux-x86_64.tar.gz"
      sha256 "cbc933c501a02bf5f08f04bec9b9a7ebebc6b1a089cb33455c81214a83774773"
    end
  end

  def install
    bin.install "hotspots"
  end

  test do
    system "#{bin}/hotspots", "--version"
  end
end
