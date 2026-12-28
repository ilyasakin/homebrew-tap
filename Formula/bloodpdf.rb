class Bloodpdf < Formula
  desc "Pure-Blood (caps: [], 0 unsafe) HTML5+CSS3 to PDF 1.7 engine (0.9983 SSIM Chrome 159, O(1) streaming)"
  homepage "https://ilyasakin.dev/bloodpdf/"
  url "https://github.com/ilyasakin/bloodpdf/releases/download/v1.2.0/bloodpdf-v1.2.0-darwin-arm64.tar.gz"
  version "1.2.0"
  sha256 "a4dcfa3044d3e55dc697d0bc525a7aa204398edcb10b9c4eee84e25f7dfaa85c"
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
