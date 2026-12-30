class Lid < Formula
  desc "Run coding agents in a sandbox set up for your project"
  homepage "https://github.com/neoighodaro/lid"
  version "0.0.19"

  on_macos do
    on_arm do
      url "https://github.com/neoighodaro/lid/releases/download/v0.0.19/lid-v0.0.19-darwin-arm64.tar.gz"
      sha256 "072187872d09bc53051cea7ee4330ab20b7e92e57f741c8f6435072fc0c32a00"
    end
    on_intel do
      url "https://github.com/neoighodaro/lid/releases/download/v0.0.19/lid-v0.0.19-darwin-amd64.tar.gz"
      sha256 "67bf8f7b3d1c3006a54a7888d82b83f6e83b3cb0c60402858665706e1aed5fdc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/neoighodaro/lid/releases/download/v0.0.19/lid-v0.0.19-linux-arm64.tar.gz"
      sha256 "45a79f49551a35f2148d1c6ee074e97d9c58e49359521a95e4b952320a1948ef"
    end
    on_intel do
      url "https://github.com/neoighodaro/lid/releases/download/v0.0.19/lid-v0.0.19-linux-amd64.tar.gz"
      sha256 "1e331381680701d3048c0a75060a11a852925b5743ee2a044d49e0d07ad3e2bf"
    end
  end

  def install
    bin.install "lid"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lid --version")
  end
end
