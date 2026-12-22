class MigaduCli < Formula
  desc "Cross-platform CLI for the Migadu email hosting API"
  homepage "https://github.com/ifthenelse/migadu-cli"
  version "0.9.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ifthenelse/migadu-cli/releases/download/v0.9.3/migadu-v0.9.3-darwin-arm64.tar.gz"
      sha256 "3c11f6f117c02940b9b5ac2346862b48a2d984dfb919bbf413a2b0d6085f2848"
    end
    on_intel do
      url "https://github.com/ifthenelse/migadu-cli/releases/download/v0.9.3/migadu-v0.9.3-darwin-x64.tar.gz"
      sha256 "64b95964ff839b57e20ebc489e483e17e34ecdc49e1f7256aa5b53b365047f3a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ifthenelse/migadu-cli/releases/download/v0.9.3/migadu-v0.9.3-linux-arm64.tar.gz"
      sha256 "277ab9cd245ad41814af8adcdebc7303aa559d6aceac89e840c8d8d87fb668c4"
    end
    on_intel do
      url "https://github.com/ifthenelse/migadu-cli/releases/download/v0.9.3/migadu-v0.9.3-linux-x64.tar.gz"
      sha256 "3a7dc9d4e0cb1881c966856329f68c74654ef13e9a6c2c63e7ab38e7d3be0423"
    end
  end

  def install
    bin.install Dir["migadu-*/migadu"].first => "migadu"
  end

  test do
    assert_match "migadu", shell_output("#{bin}/migadu --help")
  end
end
