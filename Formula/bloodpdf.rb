class Bloodpdf < Formula
  desc "Fast, deterministic, SSRF-impossible HTML/CSS-to-PDF engine with PDF/A-2/3 and PDF/UA-1"
  homepage "https://ilyasakin.dev/bloodpdf/"
  version "1.5.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ilyasakin/bloodpdf/releases/download/v1.5.2/bloodpdf-v1.5.2-darwin-arm64.tar.gz"
      sha256 "cdd515ffe7e2a1ade0779ae61ae6a2a83f72fbede97bc7ca7a99a6217d08dfbc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ilyasakin/bloodpdf/releases/download/v1.5.2/bloodpdf-v1.5.2-linux-arm64.tar.gz"
      sha256 "bac9b960c42cb3b0ae5e8c6301e2832f7816d954e295acada1be5b9b37290afc"
    end
    on_intel do
      url "https://github.com/ilyasakin/bloodpdf/releases/download/v1.5.2/bloodpdf-v1.5.2-linux-x86_64.tar.gz"
      sha256 "2d1ba59e5120a6106a28daefc8319c2d14c3981dbb83e7da424ee045db771c93"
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
