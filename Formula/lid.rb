class Lid < Formula
  desc "Run coding agents in a sandbox set up for your project"
  homepage "https://github.com/neoighodaro/lid"
  version "0.0.17"

  on_macos do
    on_arm do
      url "https://github.com/neoighodaro/lid/releases/download/v0.0.17/lid-v0.0.17-darwin-arm64.tar.gz"
      sha256 "f70ad060bbf7d4d2728676784e8e31ba6aabb9b3fc377c13293cbdee37e3021e"
    end
    on_intel do
      url "https://github.com/neoighodaro/lid/releases/download/v0.0.17/lid-v0.0.17-darwin-amd64.tar.gz"
      sha256 "47f58d00848b0820a73c237b7898f6d1250bca1d849eb15d80d11c59b7e1ee9f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/neoighodaro/lid/releases/download/v0.0.17/lid-v0.0.17-linux-arm64.tar.gz"
      sha256 "42cf9a6054e45003f1060cea7efdb45c96a868c02ad4b5eabb183e68e26b3b30"
    end
    on_intel do
      url "https://github.com/neoighodaro/lid/releases/download/v0.0.17/lid-v0.0.17-linux-amd64.tar.gz"
      sha256 "62275635668c555db541a94179865ed11e828cf9a1499aedbede08d6fa516141"
    end
  end

  def install
    bin.install "lid"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lid --version")
  end
end
