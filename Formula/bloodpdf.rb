class Bloodpdf < Formula
  desc "Pure-Blood (caps: [], 0 unsafe) HTML5+CSS3 to PDF 1.7 engine (0.9989 SSIM Chrome 159)"
  homepage "https://ilyasakin.dev/bloodpdf/"
  url "https://github.com/ilyasakin/bloodpdf/releases/download/v1.0.0/bloodpdf-v1.0.0-darwin-arm64.tar.gz"
  version "1.0.0"
  sha256 "9644ad5411c55ac73a5c2a5157f8d0e814e533fd42abd14806ad2d9a2d7988b7"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "bloodpdf"
    pkgshare.install "fonts" if File.directory?("fonts")
  end

  test do
    assert_match "bloodpdf 1.0.0", shell_output("#{bin}/bloodpdf --version")
  end
end
