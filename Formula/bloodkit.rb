class Bloodkit < Formula
  desc "Pure-Blood (caps: [], 0 unsafe) virtual Bash & O(1) CoW VFS sandbox (723x faster than bash)"
  homepage "https://ilyasakin.dev/bloodkit/"
  url "https://github.com/ilyasakin/bloodkit/releases/download/v1.2.0/bloodkit-v1.2.0-darwin-arm64.tar.gz"
  version "1.2.0"
  sha256 "db492d16a58af0242914751fb3aadfb3ea50401cb1c5b481ce9e17fb5c7c1185"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "bloodkit"
  end

  test do
    assert_match "hello", shell_output("#{bin}/bloodkit -c 'echo hello'")
  end
end
