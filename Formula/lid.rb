class Lid < Formula
  desc "Run coding agents in a sandbox set up for your project"
  homepage "https://github.com/neoighodaro/lid"
  version "0.0.21"

  on_macos do
    on_arm do
      url "https://github.com/neoighodaro/lid/releases/download/v0.0.21/lid-v0.0.21-darwin-arm64.tar.gz"
      sha256 "d15771a0af4113d3caa5aa38d96791f635532f6af35276123ce4fd9a585a4799"
    end
    on_intel do
      url "https://github.com/neoighodaro/lid/releases/download/v0.0.21/lid-v0.0.21-darwin-amd64.tar.gz"
      sha256 "e8dcc9e901e315fbc3edaf495fb092bf147632164d894d822cafa4f1fc774dbe"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/neoighodaro/lid/releases/download/v0.0.21/lid-v0.0.21-linux-arm64.tar.gz"
      sha256 "525cc4e70889c565ea4bfc9b67bc1c479710d8cc01e8fd168ef3aafc20d54d08"
    end
    on_intel do
      url "https://github.com/neoighodaro/lid/releases/download/v0.0.21/lid-v0.0.21-linux-amd64.tar.gz"
      sha256 "b72f8bd6501793c1c0369c3735448300e110382ea71e7715c57927f8629b26a5"
    end
  end

  def install
    bin.install "lid"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lid --version")
  end
end
