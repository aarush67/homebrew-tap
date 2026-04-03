class Devlycli < Formula
  desc "CLI companion for the Devly menu-bar app"
  homepage "https://devly.techfixpro.net"
  url "https://github.com/aarush67/devly-releases/releases/download/v2.0.0/DevlyCLI-v2.0.0-macos.tar.gz"
  sha256 "ed3ca0157e4c77ef798ce4ec372745218003b93f01759bcb4931b259e8d52df7"
  version "2.0.0"

  def install
    bin.install "DevlyCLI" => "devly"
  end

  test do
    assert_match "usage", shell_output("#{bin}/devly --help 2>&1", 1)
  end
end
