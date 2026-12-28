class Bloodywasm < Formula
  desc "Pure-Blood (caps: [], 0 unsafe) WebAssembly 1.0 + WASI Preview 1 runtime (100% W3C spec)"
  homepage "https://ilyasakin.dev/bloodywasm/"
  url "https://github.com/ilyasakin/bloodywasm/releases/download/v1.0.0/bloodywasm-v1.0.0-darwin-arm64.tar.gz"
  version "1.0.0"
  sha256 "df0f99d19991dffb828afea214cfb0affc4e15e11cf9fd57f0881565b5a972b1"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "bloodywasm"
  end

  test do
    assert_predicate bin/"bloodywasm", :exist?
  end
end
