# typed: false
# frozen_string_literal: true

class Xceval < Formula
  desc "Run and inspect Apple Evaluations workflows from the command-line"
  homepage "https://github.com/rudrankriyam/Evaluations-Framework-CLI"
  url "https://github.com/rudrankriyam/Evaluations-Framework-CLI/releases/download/1.0.0/xceval_1.0.0_macOS_universal"
  version "1.0.0"
  sha256 "4bec3610b5ecff0b0b9a472aa1f336ffaa4018d46601c16b27900d434e998b99"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on :macos

  def install
    bin.install "xceval_1.0.0_macOS_universal" => "xceval"
  end

  test do
    assert_match "Apple Evaluations", shell_output("#{bin}/xceval --help")
  end
end
