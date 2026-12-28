class Bloodpdf < Formula
  desc "Pure-Blood (caps: [], 0 unsafe) HTML5+CSS3 to PDF 1.7 engine (0.9983 SSIM Chrome 159, O(1) streaming)"
  homepage "https://ilyasakin.dev/bloodpdf/"
  url "https://github.com/ilyasakin/bloodpdf/releases/download/v1.1.1/bloodpdf-v1.1.1-darwin-arm64.tar.gz"
  version "1.1.1"
  sha256 "fb538c44d2b6ac0204377a79252ce3a643b448dc279e3f5309bc7c97498298bb"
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
