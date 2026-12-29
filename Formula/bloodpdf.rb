class Bloodpdf < Formula
  desc "Pure-Blood (caps: [], 0 unsafe) HTML5+CSS3 to PDF 1.7 engine (0.9983 SSIM Chrome 159, O(1) streaming)"
  homepage "https://ilyasakin.dev/bloodpdf/"
  url "https://github.com/ilyasakin/bloodpdf/releases/download/v1.4.0/bloodpdf-v1.4.0-darwin-arm64.tar.gz"
  version "1.4.0"
  sha256 "8b231d0de5d66f679cf4e6b86a39a5780c026756d6bb814edf952a36c4ef58ed"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "bloodpdf"
    pkgshare.install "fonts" if File.directory?("fonts")
  end

  test do
    assert_match "bloodpdf 1.3.0", shell_output("#{bin}/bloodpdf --version")
  end
end
