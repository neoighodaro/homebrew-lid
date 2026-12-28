class Lid < Formula
  desc "Run coding agents in a sandbox set up for your project"
  homepage "https://github.com/neoighodaro/lid"
  version "0.0.16"

  on_macos do
    on_arm do
      url "https://github.com/neoighodaro/lid/releases/download/v0.0.16/lid-v0.0.16-darwin-arm64.tar.gz"
      sha256 "1993db490b0af184d19d0d2f3f9352e4ce328c36b2365450954dc59f6ff4651a"
    end
    on_intel do
      url "https://github.com/neoighodaro/lid/releases/download/v0.0.16/lid-v0.0.16-darwin-amd64.tar.gz"
      sha256 "178590f96dbf1ffd5146dddf8dd61e9c8807e4f7a006d9112ab90e1417c18386"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/neoighodaro/lid/releases/download/v0.0.16/lid-v0.0.16-linux-arm64.tar.gz"
      sha256 "73c09a546d27cd1ddb790b711617ed69bc51b49c4f4af273bf291de4bbb9e133"
    end
    on_intel do
      url "https://github.com/neoighodaro/lid/releases/download/v0.0.16/lid-v0.0.16-linux-amd64.tar.gz"
      sha256 "16aa9867df34a48446aaa9de03fdc8c9139d30022ff10e242d2956f9a03f6031"
    end
  end

  def install
    bin.install "lid"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lid --version")
  end
end
