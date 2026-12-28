class Bloodpdf < Formula
  desc "Pure-Blood (caps: [], 0 unsafe) HTML5+CSS3 to PDF 1.7 engine (0.9983 SSIM Chrome 159, O(1) streaming)"
  homepage "https://ilyasakin.dev/bloodpdf/"
  url "https://github.com/ilyasakin/bloodpdf/releases/download/v1.2.3/bloodpdf-v1.2.3-darwin-arm64.tar.gz"
  version "1.2.3"
  sha256 "06a24e2cda4671b04e608400a468166adbe1a22ae8b32990cc5b7fbabf2fa0e2"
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
