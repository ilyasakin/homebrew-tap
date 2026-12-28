class Bloodpdf < Formula
  desc "Pure-Blood (caps: [], 0 unsafe) HTML5+CSS3 to PDF 1.7 engine (0.9983 SSIM Chrome 159, O(1) streaming)"
  homepage "https://ilyasakin.dev/bloodpdf/"
  url "https://github.com/ilyasakin/bloodpdf/releases/download/v1.2.2/bloodpdf-v1.2.2-darwin-arm64.tar.gz"
  version "1.2.2"
  sha256 "03a4dd8585affbdc941286781decee7c6d8c5897dfb32d7d6df4a5a222919cc3"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "bloodpdf"
    pkgshare.install "fonts" if File.directory?("fonts")
  end

  test do
    assert_match "bloodpdf 1.1.1", shell_output("#{bin}/bloodpdf --version")
  end
end
