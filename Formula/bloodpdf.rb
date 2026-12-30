class Bloodpdf < Formula
  desc "Fast, deterministic, SSRF-impossible HTML/CSS-to-PDF engine with PDF/A-2/3 and PDF/UA-1"
  homepage "https://ilyasakin.dev/bloodpdf/"
  version "1.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ilyasakin/bloodpdf/releases/download/v1.5.0/bloodpdf-v1.5.0-darwin-arm64.tar.gz"
      sha256 "ab7e0b6e3a020cddbbf8caeb80f0b895f145f59a9a412479703ecdf3d37c4bcc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ilyasakin/bloodpdf/releases/download/v1.5.0/bloodpdf-v1.5.0-linux-arm64.tar.gz"
      sha256 "cc445ccd009b5d965f1f234639d41e781da3cf137c0c6675c95f7a77d9784c0b"
    end
    on_intel do
      url "https://github.com/ilyasakin/bloodpdf/releases/download/v1.5.0/bloodpdf-v1.5.0-linux-x86_64.tar.gz"
      sha256 "d45f825bab9bac3749e91359c2cd13558420c6a027b0623f2488ef3d2c2196c5"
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
