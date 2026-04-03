class Devlycli < Formula
  desc "CLI companion for the Devly menu-bar app"
  homepage "https://devly.techfixpro.net"
  url "https://github.com/aarush67/Devly/releases/download/v1.0.0/DevlyCLI-v1.0.0-macos.tar.gz"
  sha256 "4287429b26f004279127b60b26b4f29fa435fae731f7c8cad97ab230d4d5cefb"
  version "1.0.0"

  def install
    bin.install "DevlyCLI" => "devly"
  end

  test do
    assert_match "usage", shell_output("#{bin}/devly --help 2>&1", 1)
  end
end
