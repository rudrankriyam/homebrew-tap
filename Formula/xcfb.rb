# typed: false
# frozen_string_literal: true

class Xcfb < Formula
  desc "Unofficial CLI for automating Apple Feedback Assistant workflows"
  homepage "https://github.com/rudrankriyam/Feedback-Assistant-CLI"
  url "https://github.com/rudrankriyam/Feedback-Assistant-CLI/releases/download/0.3.3/xcfb_0.3.3_macOS_universal"
  version "0.3.3"
  sha256 "1e098e34987608c9f349fb342da83395a74cbf77f1bffaecfa57431363563fa6"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on :macos

  def install
    bin.install "xcfb_0.3.3_macOS_universal" => "xcfb"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/xcfb --version").strip
  end
end
