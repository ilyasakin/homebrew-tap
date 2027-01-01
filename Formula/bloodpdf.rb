class Bloodpdf < Formula
  desc "Fast, deterministic, SSRF-impossible HTML/CSS-to-PDF engine with PDF/A-2/3 and PDF/UA-1"
  homepage "https://ilyasakin.dev/bloodpdf/"
  version "1.8.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ilyasakin/bloodpdf/releases/download/v1.8.1/bloodpdf-v1.8.1-darwin-arm64.tar.gz"
      sha256 "3bbc0dbd866ed0ff51d9889c0ba978c532b5da6ed35dfb3efb4313f18037cbaa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ilyasakin/bloodpdf/releases/download/v1.8.1/bloodpdf-v1.8.1-linux-arm64.tar.gz"
      sha256 "032ed2e38cb0d79d340c00520fd7cc058c962904bd663eb1c41b4738b4e9be72"
    end
    on_intel do
      url "https://github.com/ilyasakin/bloodpdf/releases/download/v1.8.1/bloodpdf-v1.8.1-linux-x86_64.tar.gz"
      sha256 "e617a8763c15aaef8ce536597d64b382f6339e33a4a3e0d5d3f98560fbf02d60"
    end
  end

  def install
    bin.install "bloodpdf"
    pkgshare.install "fonts" if File.directory?("fonts")
  end

  test do
    assert_match "bloodpdf #{version}", shell_output("#{bin}/bloodpdf --version")
  end
end
