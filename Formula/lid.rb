class Lid < Formula
  desc "Run coding agents in a sandbox set up for your project"
  homepage "https://github.com/neoighodaro/lid"
  version "0.0.20"

  on_macos do
    on_arm do
      url "https://github.com/neoighodaro/lid/releases/download/v0.0.20/lid-v0.0.20-darwin-arm64.tar.gz"
      sha256 "d6c17f8b2598cb11a769cfd26d2d391e32b55ac05cf41dd8c522cc8d3bfaa54b"
    end
    on_intel do
      url "https://github.com/neoighodaro/lid/releases/download/v0.0.20/lid-v0.0.20-darwin-amd64.tar.gz"
      sha256 "c2249d3de6313cb533572f41033e0819745fecb3c4acbcfd00961d7459b2464e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/neoighodaro/lid/releases/download/v0.0.20/lid-v0.0.20-linux-arm64.tar.gz"
      sha256 "6300c87d8cfa31ed24f34dac1f7b91e094d04d17c34221919e59b047ac15f790"
    end
    on_intel do
      url "https://github.com/neoighodaro/lid/releases/download/v0.0.20/lid-v0.0.20-linux-amd64.tar.gz"
      sha256 "8d44c8a0c4e11b973ad74084352852c25bf6bc43215d47708ae7d1d0dd6a0d89"
    end
  end

  def install
    bin.install "lid"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lid --version")
  end
end
