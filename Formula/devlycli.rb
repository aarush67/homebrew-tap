class Devlycli < Formula
  desc "CLI companion for the Devly menu-bar app"
  homepage "https://devly.techfixpro.net"
  url "https://github.com/aarush67/devly-releases/releases/download/v2.0.0/DevlyCLI-v2.0.0-macos.tar.gz"
  sha256 "52cb4fed2f47b8fd618f2fdce7ce39482df6ca3ed502a872d3281388bed06f68"
  version "2.0.0"

  def install
    bin.install "DevlyCLI" => "devly"
  end

  test do
    assert_match "usage", shell_output("#{bin}/devly --help 2>&1", 1)
  end
end
