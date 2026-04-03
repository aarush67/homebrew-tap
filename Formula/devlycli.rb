class Devlycli < Formula
  desc "CLI companion for the Devly menu-bar app"
  homepage "https://devly.techfixpro.net"
  url "https://github.com/aarush67/devly-releases/releases/download/v0.0.1/DevlyCLI-v0.0.1-macos.tar.gz"
  sha256 "b8fdd91aa047cdc511618c1ad1a00bf8714d13dcd9297105d75156717a7402bb"
  version "0.0.1"

  def install
    bin.install "DevlyCLI" => "devly"
  end

  test do
    assert_match "usage", shell_output("#{bin}/devly --help 2>&1", 1)
  end
end
