# This file is a template — placeholders are substituted by the release workflow.
# The rendered version lives in https://github.com/berg/homebrew-wattson
class Wattson < Formula
  desc "RF Power Meter TUI for RPM-series RF power meters"
  homepage "https://github.com/berg/wattson"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/berg/wattson/releases/download/v0.2.0/wattson-v0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "5f3eab5b9eae8ca6e8fff54f6a20ca6fce6aca4ceeb81e01667b0cde3debb451"
    end
    on_arm do
      url "https://github.com/berg/wattson/releases/download/v0.2.0/wattson-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "ec11bf275f0566c14b3ebc5909eabe5c75b8fdf6ef646253e3b39740b81f6cf7"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/berg/wattson/releases/download/v0.2.0/wattson-v0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "62aad0afec18632b8790e4c6b6140e14cbeeca1de5f2cab737b6af020dc2c2de"
    end
    on_arm do
      url "https://github.com/berg/wattson/releases/download/v0.2.0/wattson-v0.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "755024d2cec7f1198941503ab761ea987c92062399c9f759c888e544fe3dab40"
    end
  end

  def install
    bin.install "wattson"
  end

  test do
    assert_match "wattson", shell_output("#{bin}/wattson --help 2>&1")
  end
end
