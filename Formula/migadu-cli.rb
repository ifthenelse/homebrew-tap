class MigaduCli < Formula
  desc "Cross-platform CLI for the Migadu email hosting API"
  homepage "https://github.com/ifthenelse/migadu-cli"
  version "0.9.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ifthenelse/migadu-cli/releases/download/v0.9.4/migadu-v0.9.4-darwin-arm64.tar.gz"
      sha256 "79e1107f9175a12bbc2bdaa750034d6b05397e41c499d08d0ecc7d126b41218a"
    end
    on_intel do
      url "https://github.com/ifthenelse/migadu-cli/releases/download/v0.9.4/migadu-v0.9.4-darwin-x64.tar.gz"
      sha256 "2cadbeff858be4d64fcad0d22a5b214eeface42124461c43c3e1f7e3558c8a2d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ifthenelse/migadu-cli/releases/download/v0.9.4/migadu-v0.9.4-linux-arm64.tar.gz"
      sha256 "ea7172688f1b812be274ac01c8e4e01c42985a77b6d0587d25deab11e74690b5"
    end
    on_intel do
      url "https://github.com/ifthenelse/migadu-cli/releases/download/v0.9.4/migadu-v0.9.4-linux-x64.tar.gz"
      sha256 "09360ac33c0903f3c8f9ebbb497cc7fb759b174540ebf7c6dfa5b41c89c26432"
    end
  end

  def install
    bin.install "migadu" # Homebrew already enters the archive's single top directory
  end

  test do
    assert_match "migadu", shell_output("#{bin}/migadu --help")
  end
end
