class Ascot < Formula
  desc "Type checker and code intelligence engine for InterSystems ObjectScript"
  homepage "https://github.com/intersystems-community/ascot"
  version "0.8.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    url "https://github.com/intersystems-community/ascot/releases/download/v0.8.1/ascot-cli-universal-apple-darwin.tar.gz"
    sha256 "68f71df425fbbaec4f8c384cc119458c9d87c22aa59b9cad091e3f69ee210c11"
  end

  on_linux do
    on_intel do
      url "https://github.com/intersystems-community/ascot/releases/download/v0.8.1/ascot-cli-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2783225d5a53b56738c220e7f6f1ac3903a3775a3ab785a63cb2d242ddee75bd"
    end
    on_arm do
      url "https://github.com/intersystems-community/ascot/releases/download/v0.8.1/ascot-cli-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cf0650c4e9ada9cc0fa924184fcd4ffb529d0193d28f31ff100db579dadc9da4"
    end
  end

  def install
    bin.install "ascot"
  end

  test do
    assert_match "ascot 0.8.1", shell_output("#{bin}/ascot --version")
  end
end
