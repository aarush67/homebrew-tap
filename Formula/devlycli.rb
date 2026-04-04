class Devlycli < Formula
  desc "CLI companion for the Devly menu-bar app"
  homepage "https://devly.techfixpro.net"
  url "https://github.com/aarush67/devly-releases/releases/download/v2.0.0/DevlyCLI-v2.0.0-macos.tar.gz"
  sha256 "268105fbd49ab6d3ca3e70ef5df27b780afb5ef0d02bbb47e50e7f3b91e73912"
  version "2.0.0"

  def install
    bin.install "DevlyCLI" => "devly"
  end

  test do
    assert_match "usage", shell_output("#{bin}/devly --help 2>&1", 1)
  end
end
