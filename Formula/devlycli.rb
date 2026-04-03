class Devlycli < Formula
  desc "CLI companion for the Devly menu-bar app"
  homepage "https://devly.techfixpro.net"
  url "https://github.com/aarush67/devly-releases/releases/download/v0.0.2/DevlyCLI-v0.0.2-macos.tar.gz"
  sha256 "9836e2a70d27e90ed1d74b17809e466acda8401120ea0b7b09cc3d7c161f2099"
  version "0.0.2"

  def install
    bin.install "DevlyCLI" => "devly"
  end

  test do
    assert_match "usage", shell_output("#{bin}/devly --help 2>&1", 1)
  end
end
