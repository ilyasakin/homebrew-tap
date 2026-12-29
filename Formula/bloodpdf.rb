class Bloodpdf < Formula
  desc "Pure-Blood (caps: [], 0 unsafe) HTML5+CSS3 to PDF 1.7 engine (0.9983 SSIM Chrome 159, O(1) streaming)"
  homepage "https://ilyasakin.dev/bloodpdf/"
  url "https://github.com/ilyasakin/bloodpdf/releases/download/v1.3.0/bloodpdf-v1.3.0-darwin-arm64.tar.gz"
  version "1.3.0"
  sha256 "46a0b596535d90b10d59474d291e3bd9f5f322208bbf9d58dfac30b0734aac2e"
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
