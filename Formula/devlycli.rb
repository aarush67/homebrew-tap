class Devlycli < Formula
  desc "CLI companion for the Devly menu-bar app"
  homepage "https://devly.techfixpro.net"
  url "https://github.com/aarush67/Devly/releases/download/v1.0.0/DevlyCLI-v1.0.0-macos.tar.gz"
  sha256 "a1ab0425043ef7777a00c70506f58785921676555403bf00b0816d80eea13a2e"
  version "1.0.0"

  def install
    bin.install "DevlyCLI" => "devly"
  end

  test do
    assert_match "usage", shell_output("#{bin}/devly --help 2>&1", 1)
  end
end
