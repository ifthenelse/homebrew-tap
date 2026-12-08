class MigaduCli < Formula
  desc "Unofficial command-line for Migadu email hosting"
  homepage "https://ifthenelse.github.io/migadu-cli/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ifthenelse/migadu-cli/releases/download/v0.7.1/migadu-v0.7.1-darwin-arm64.tar.gz"
      sha256 "aba875268d3efb086f75f33113633e49c2768621c757be47d4df780bb9b3957f"
    end
    on_intel do
      url "https://github.com/ifthenelse/migadu-cli/releases/download/v0.7.1/migadu-v0.7.1-darwin-x64.tar.gz"
      sha256 "db7e3858b51be3a75856c5868b978313227a32acb741812f670711ba6c8ac3db"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ifthenelse/migadu-cli/releases/download/v0.7.1/migadu-v0.7.1-linux-arm64.tar.gz"
      sha256 "325920951b085237ff57497394a87f2a5c639094b3e2c63110d9bf3c01ce40ea"
    end
    on_intel do
      url "https://github.com/ifthenelse/migadu-cli/releases/download/v0.7.1/migadu-v0.7.1-linux-x64.tar.gz"
      sha256 "c2adad7776c5b0803bcd705fcf4c09dafb5c93845a839312ae5a1fda3488d8e2"
    end
  end

  def install
    bin.install "migadu"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/migadu --version")
  end
end
