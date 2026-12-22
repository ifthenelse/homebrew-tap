class MigaduCli < Formula
  desc "Cross-platform CLI for the Migadu email hosting API"
  homepage "https://github.com/ifthenelse/migadu-cli"
  version "0.7.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ifthenelse/migadu-cli/releases/download/v0.7.3/migadu-v0.7.3-darwin-arm64.tar.gz"
      sha256 "c925613d3fc4d7027441ff090a63e724b44b290eafb1355c4d8be90b0c81a650"
    end
    on_intel do
      url "https://github.com/ifthenelse/migadu-cli/releases/download/v0.7.3/migadu-v0.7.3-darwin-x64.tar.gz"
      sha256 "b653518185b261cfbca2dc7c415e93c60257df90e0dbfb6f4ccd3bdadb7c9c0e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ifthenelse/migadu-cli/releases/download/v0.7.3/migadu-v0.7.3-linux-arm64.tar.gz"
      sha256 "332c71d52b2f1bc2bf14931abab70a408cb86ad53f335f2e71bd1271d52a2103"
    end
    on_intel do
      url "https://github.com/ifthenelse/migadu-cli/releases/download/v0.7.3/migadu-v0.7.3-linux-x64.tar.gz"
      sha256 "9263b1f7f2d6699be8014c05119b98d289d9836be76f2a119760660ae9a84a31"
    end
  end

  def install
    bin.install Dir["migadu-*/migadu"].first => "migadu"
  end

  test do
    assert_match "migadu", shell_output("#{bin}/migadu --help")
  end
end
