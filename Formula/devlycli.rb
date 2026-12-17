class Devlycli < Formula
  desc "CLI companion for the Devly menu-bar app"
  homepage "https://devly.techfixpro.net"
  url "https://github.com/aarush67/devly-releases/releases/download/v3.0.0/DevlyCLI-v3.0.0-macos.tar.gz"
  sha256 "f80c0d35b00d9aa84f2a22f5e8d55363ccac60a650ccaae98725881285202c4c"
  version "3.0.0"

  def install
    bin.install "DevlyCLI" => "devly"
  end

  test do
    assert_match "usage", shell_output("#{bin}/devly --help 2>&1", 1)
  end
end
