class Hinge < Formula
  desc "Unofficial, read-only command-line client for your own Hinge account"
  homepage "https://github.com/ifthenelse/hinge-cli"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ifthenelse/hinge-cli/releases/download/v0.2.11/hinge-aarch64-apple-darwin.tar.gz"
      sha256 "24757562e3cffb3f90a12eaa66c3cc12dc16fcba1ddf81db54d7d73b6168a0e4"
    end
    on_intel do
      url "https://github.com/ifthenelse/hinge-cli/releases/download/v0.2.11/hinge-x86_64-apple-darwin.tar.gz"
      sha256 "c06e18b547fdb37c30dc14bfa03b7d9dd5da4ace2a96a2dd810317d6931759e5"
    end
  end

  on_linux do
    # No arm64 Linux build is published. The arm block reuses the x86_64 archive only so the
    # formula loads there, and depends_on stops the install with a clear message.
    on_intel do
      url "https://github.com/ifthenelse/hinge-cli/releases/download/v0.2.11/hinge-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "de99d413054c749f47082aa4674adb077cf50d9daacf71601d1c1e3fd1153635"
    end
    on_arm do
      url "https://github.com/ifthenelse/hinge-cli/releases/download/v0.2.11/hinge-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "de99d413054c749f47082aa4674adb077cf50d9daacf71601d1c1e3fd1153635"
      depends_on arch: :x86_64
    end
  end

  def install
    bin.install "hinge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hinge --version")
  end
end
