class Ascot < Formula
  desc "Type checker and code intelligence engine for InterSystems ObjectScript"
  homepage "https://github.com/intersystems-community/ascot"
  version "0.8.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    url "https://github.com/intersystems-community/ascot/releases/download/v0.8.0/ascot-cli-universal-apple-darwin.tar.gz"
    sha256 "d03c0c64e9a822055ec90a3d92a8f1750d60f8e5cfb0fc7bd9974d78d8b1091d"
  end

  on_linux do
    on_intel do
      url "https://github.com/intersystems-community/ascot/releases/download/v0.8.0/ascot-cli-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fee73c5caa527789b21e1afaace61044c5943c0960f138689f9e504f3b9f5bf5"
    end
    on_arm do
      url "https://github.com/intersystems-community/ascot/releases/download/v0.8.0/ascot-cli-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "291a1aa7e13a4f95e2656a01d10909a84e1bf0a22631298caf3da09806b7e957"
    end
  end

  def install
    bin.install "ascot"
  end

  test do
    assert_match "ascot 0.8.0", shell_output("#{bin}/ascot --version")
  end
end
