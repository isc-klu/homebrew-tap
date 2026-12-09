class Ascot < Formula
  desc "Type checker and code intelligence engine for InterSystems ObjectScript"
  homepage "https://github.com/intersystems-community/ascot"
  version "0.8.2"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    url "https://github.com/intersystems-community/ascot/releases/download/v0.8.2/ascot-cli-universal-apple-darwin.tar.gz"
    sha256 "48d2b4d99295363428606887b5390607843990ee72028849d478b88f61e4540b"
  end

  on_linux do
    on_intel do
      url "https://github.com/intersystems-community/ascot/releases/download/v0.8.2/ascot-cli-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8df0f5636cd0c2ab00da0cde1b45ffe22ff9a83e22069642d72117749fb82060"
    end
    on_arm do
      url "https://github.com/intersystems-community/ascot/releases/download/v0.8.2/ascot-cli-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "73a8b9ffb977d3ba4ff98b96c0c592b65b056691c58bf7bfa5375a3d832d72a0"
    end
  end

  def install
    bin.install "ascot"
  end

  test do
    assert_match "ascot 0.8.2", shell_output("#{bin}/ascot --version")
  end
end
