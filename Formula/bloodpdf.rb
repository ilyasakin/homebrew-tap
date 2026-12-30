class Bloodpdf < Formula
  desc "Fast, deterministic, SSRF-impossible HTML/CSS-to-PDF engine with PDF/A-2/3 and PDF/UA-1"
  homepage "https://ilyasakin.dev/bloodpdf/"
  version "1.5.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ilyasakin/bloodpdf/releases/download/v1.5.4/bloodpdf-v1.5.4-darwin-arm64.tar.gz"
      sha256 "5b57a391e8960b3aa1bbd0229e1ca04e67773c0d2f699c40b3cf8950d6930523"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ilyasakin/bloodpdf/releases/download/v1.5.4/bloodpdf-v1.5.4-linux-arm64.tar.gz"
      sha256 "dff57819d478e60675a3f52e93c8f11759ac0b878f718ea91e170f438d84c32f"
    end
    on_intel do
      url "https://github.com/ilyasakin/bloodpdf/releases/download/v1.5.4/bloodpdf-v1.5.4-linux-x86_64.tar.gz"
      sha256 "a022a3d0805ec0dbf7bc7c352add5a5fef7ca478a2476735c8bc2b0d612cddea"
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
