class Bloodpdf < Formula
  desc "Fast, deterministic, SSRF-impossible HTML/CSS-to-PDF engine with PDF/A-2/3 and PDF/UA-1"
  homepage "https://ilyasakin.dev/bloodpdf/"
  version "1.5.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ilyasakin/bloodpdf/releases/download/v1.5.3/bloodpdf-v1.5.3-darwin-arm64.tar.gz"
      sha256 "1a95de34489a05c566b7e1e908ee440256f18450476aadf6064c3cfb2dc392b1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ilyasakin/bloodpdf/releases/download/v1.5.3/bloodpdf-v1.5.3-linux-arm64.tar.gz"
      sha256 "d220556d01c1bd18a2a600bd2d4b33dc074919e79af7a9c95c9be92d93bdb6ab"
    end
    on_intel do
      url "https://github.com/ilyasakin/bloodpdf/releases/download/v1.5.3/bloodpdf-v1.5.3-linux-x86_64.tar.gz"
      sha256 "35113be40c17fdc7aa948957e74ca76aff45c32d95fa3bf7b89d3274a2558641"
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
