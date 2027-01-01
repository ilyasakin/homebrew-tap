class Bloodpdf < Formula
  desc "Fast, deterministic, SSRF-impossible HTML/CSS-to-PDF engine with PDF/A-2/3 and PDF/UA-1"
  homepage "https://ilyasakin.dev/bloodpdf/"
  version "1.8.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ilyasakin/bloodpdf/releases/download/v1.8.2/bloodpdf-v1.8.2-darwin-arm64.tar.gz"
      sha256 "2ba28cc23a35666e8415d30e668c03b78c14eef54fc41ab3dde2d5b52f4d6e0e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ilyasakin/bloodpdf/releases/download/v1.8.2/bloodpdf-v1.8.2-linux-arm64.tar.gz"
      sha256 "0daf2feacb117f5e30c8f5072b97777c962d2a9fabc14c356571508c0e601817"
    end
    on_intel do
      url "https://github.com/ilyasakin/bloodpdf/releases/download/v1.8.2/bloodpdf-v1.8.2-linux-x86_64.tar.gz"
      sha256 "6a7fdcabce2e046068e10838fa2c9abd3627880fac1f9bb9c5ea2679e2392a60"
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
