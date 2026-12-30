class Bloodpdf < Formula
  desc "Fast, deterministic, SSRF-impossible HTML/CSS-to-PDF engine with PDF/A-2/3 and PDF/UA-1"
  homepage "https://ilyasakin.dev/bloodpdf/"
  version "1.5.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ilyasakin/bloodpdf/releases/download/v1.5.1/bloodpdf-v1.5.1-darwin-arm64.tar.gz"
      sha256 "10a98e48ffbfd54e073291e19e17c02ecd24ac3b410b44589c4046f499c63e4f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ilyasakin/bloodpdf/releases/download/v1.5.1/bloodpdf-v1.5.1-linux-arm64.tar.gz"
      sha256 "3cd1eb17b1dc5b560e0287a38ae150f23f9b1e378b5e70322ca226686411ced5"
    end
    on_intel do
      url "https://github.com/ilyasakin/bloodpdf/releases/download/v1.5.1/bloodpdf-v1.5.1-linux-x86_64.tar.gz"
      sha256 "1e927ca8c478de1513f61275d1220a9332744b2c34ac5f4efc3bd02e1e0c3c32"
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
