class Bloodpdf < Formula
  desc "Fast, deterministic, SSRF-impossible HTML/CSS-to-PDF engine with PDF/A-2/3 and PDF/UA-1"
  homepage "https://ilyasakin.dev/bloodpdf/"
  version "1.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ilyasakin/bloodpdf/releases/download/v1.6.0/bloodpdf-v1.6.0-darwin-arm64.tar.gz"
      sha256 "e77b317909922dc45a4598c49c124b51652b4428ec752d6921823fadfb9d9dbd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ilyasakin/bloodpdf/releases/download/v1.6.0/bloodpdf-v1.6.0-linux-arm64.tar.gz"
      sha256 "ef9d9fe60f1b3a8f2015c7472403a110943468a59a198fe5bf714d05b1301874"
    end
    on_intel do
      url "https://github.com/ilyasakin/bloodpdf/releases/download/v1.6.0/bloodpdf-v1.6.0-linux-x86_64.tar.gz"
      sha256 "65b58227ffb47bf16928af07fc535478ef85303f557548b40f7be84548db90d5"
    end
  end

  def install
    bin.install "bloodpdf"
    pkgshare.install "fonts" if File.directory?("fonts")
  end

  test do
    assert_match "bloodpdf #{version}", shell_output("#{bin}/bloodpdf --version")
  end
end
