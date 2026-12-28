class Bloodpdf < Formula
  desc "Pure-Blood (caps: [], 0 unsafe) HTML5+CSS3 to PDF 1.7 engine (0.9983 SSIM Chrome 159, O(1) streaming)"
  homepage "https://ilyasakin.dev/bloodpdf/"
  url "https://github.com/ilyasakin/bloodpdf/releases/download/v1.1.0/bloodpdf-v1.1.0-darwin-arm64.tar.gz"
  version "1.1.0"
  sha256 "d027842620449387df16a0f2597220a2712a98fb8b8cd621d1cf63031d77e2e1"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "bloodpdf"
    pkgshare.install "fonts" if File.directory?("fonts")
  end

  test do
    assert_match "bloodpdf 1.1.0", shell_output("#{bin}/bloodpdf --version")
  end
end
