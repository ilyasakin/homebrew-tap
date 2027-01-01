class Bloodpdf < Formula
  desc "Fast, deterministic, SSRF-impossible HTML/CSS-to-PDF engine with PDF/A-2/3 and PDF/UA-1"
  homepage "https://ilyasakin.dev/bloodpdf/"
  version "1.8.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ilyasakin/bloodpdf/releases/download/v1.8.0/bloodpdf-v1.8.0-darwin-arm64.tar.gz"
      sha256 "8beed80cdc9b1627f31b71d952726700928f9b16367506e624fb38b31e1deb7f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ilyasakin/bloodpdf/releases/download/v1.8.0/bloodpdf-v1.8.0-linux-arm64.tar.gz"
      sha256 "64efcbc276b4f16c568ce23c80478b6cb58767e8194575a3939e106da74ac232"
    end
    on_intel do
      url "https://github.com/ilyasakin/bloodpdf/releases/download/v1.8.0/bloodpdf-v1.8.0-linux-x86_64.tar.gz"
      sha256 "e5379618beb1b8463ca206dae9416bb3ccbb113028e547ccfd486b02131a469f"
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
