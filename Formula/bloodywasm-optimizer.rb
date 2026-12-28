class BloodywasmOptimizer < Formula
  desc "Pure-Blood (caps: [], 0 unsafe) WebAssembly binary optimizer — 30.8x faster than Binaryen wasm-opt"
  homepage "https://ilyasakin.dev/bloodywasm-optimizer/"
  url "https://github.com/ilyasakin/bloodywasm-optimizer/releases/download/v1.0.0/bloodywasm-optimizer-v1.0.0-darwin-arm64.tar.gz"
  version "1.0.0"
  sha256 "1b5d1311851a567618ebd7604fc651203b9507b03a1f5697587b95a2d02a466d"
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
