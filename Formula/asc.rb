# typed: false
# frozen_string_literal: true

class Asc < Formula
  desc "Fast, AI-agent friendly CLI for App Store Connect"
  homepage "https://github.com/rorkai/App-Store-Connect-CLI"
  version "7.15.0"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on macos: :ventura

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rorkai/App-Store-Connect-CLI/releases/download/7.15.0/asc_7.15.0_macOS_arm64"
      sha256 "57129a4f2f6fb9131e8266fb3a7aafadc370452708715e5fd83a334f77c98673"
    else
      url "https://github.com/rorkai/App-Store-Connect-CLI/releases/download/7.15.0/asc_7.15.0_macOS_amd64"
      sha256 "c48a671a2d3d4ca809bcc29fbc276c04b4d11ea039580d877e3842af8e6ba839"
    end
  end

  def install
    if Hardware::CPU.arm?
      bin.install "asc_7.15.0_macOS_arm64" => "asc"
    else
      bin.install "asc_7.15.0_macOS_amd64" => "asc"
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/asc --version")
  end
end
