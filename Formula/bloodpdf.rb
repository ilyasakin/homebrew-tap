class Bloodpdf < Formula
  desc "Fast, deterministic, SSRF-impossible HTML/CSS-to-PDF engine with PDF/A-2/3 and PDF/UA-1"
  homepage "https://ilyasakin.dev/bloodpdf/"
  version "1.7.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ilyasakin/bloodpdf/releases/download/v1.7.0/bloodpdf-v1.7.0-darwin-arm64.tar.gz"
      sha256 "c62e174018126ac4a89d05d168f237c32d9e4ebbe68317dda347ff5ce4b1396d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ilyasakin/bloodpdf/releases/download/v1.7.0/bloodpdf-v1.7.0-linux-arm64.tar.gz"
      sha256 "aaa2220699f83d2b699d327ddcf804ea749d7919974e71154377ea7504edfeef"
    end
    on_intel do
      url "https://github.com/ilyasakin/bloodpdf/releases/download/v1.7.0/bloodpdf-v1.7.0-linux-x86_64.tar.gz"
      sha256 "261c72a5d3419931727f8487eb32bea09e0df7e94ed2eee35d5b691a6063e0d9"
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
