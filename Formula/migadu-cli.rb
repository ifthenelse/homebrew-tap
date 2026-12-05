class MigaduCli < Formula
  desc "Unofficial command line for Migadu email hosting"
  homepage "https://ifthenelse.github.io/migadu-cli/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ifthenelse/migadu-cli/releases/download/v0.6.3/migadu-v0.6.3-darwin-arm64.tar.gz"
      sha256 "e507bb2b880da8d4e27f16b323798edd7d4bb7c10f02b31e8c172701a09022e7"
    end
    on_intel do
      url "https://github.com/ifthenelse/migadu-cli/releases/download/v0.6.3/migadu-v0.6.3-darwin-x64.tar.gz"
      sha256 "2ef2474b30d6b21606dd9262e40f706846574e453c547394e9c4596bbdcd155f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ifthenelse/migadu-cli/releases/download/v0.6.3/migadu-v0.6.3-linux-arm64.tar.gz"
      sha256 "a9b93acf003f56c64a6149db0defd390a7f459e41109f91c995db2a777c09c26"
    end
    on_intel do
      url "https://github.com/ifthenelse/migadu-cli/releases/download/v0.6.3/migadu-v0.6.3-linux-x64.tar.gz"
      sha256 "9a9b3db78742e787ce8759829760c54b0d616c30affce55b5266fad74c4a7584"
    end
  end

  def install
    bin.install "migadu"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/migadu --version")
  end
end
