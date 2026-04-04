class Devlycli < Formula
  desc "CLI companion for the Devly menu-bar app"
  homepage "https://devly.techfixpro.net"
  url "https://github.com/aarush67/devly-releases/releases/download/v2.0.0/DevlyCLI-v2.0.0-macos.tar.gz"
  sha256 "cdf9496c967da3d226604e761278e500239fe3c65062a36b2813f9cd5f17ac2f"
  version "2.0.0"

  def install
    bin.install "DevlyCLI" => "devly"
  end

  test do
    assert_match "usage", shell_output("#{bin}/devly --help 2>&1", 1)
  end
end
