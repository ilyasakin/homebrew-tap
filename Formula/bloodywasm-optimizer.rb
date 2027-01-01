class BloodywasmOptimizer < Formula
  desc "Zero-import WebAssembly optimizer, SIMD128 vectorizer, and .bwasm wire codec written in pure Blood"
  homepage "https://ilyasakin.dev/bloodywasm-optimizer/"
  url "https://github.com/ilyasakin/bloodywasm-optimizer/releases/download/v2.0.0/bloodywasm-optimizer-v2.0.0-darwin-arm64.tar.gz"
  version "2.0.0"
  sha256 "9332b6a77dfaaa88517e87a18e04f2218e6e3f2fc3e4928f2d3de02578af2d93"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "bloodywasm-optimizer"
  end

  test do
    assert_match "bloodywasm-optimizer", shell_output("#{bin}/bloodywasm-optimizer --version")
  end
end
