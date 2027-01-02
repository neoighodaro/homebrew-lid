class Lid < Formula
  desc "Run coding agents in a sandbox set up for your project"
  homepage "https://github.com/neoighodaro/lid"
  version "0.0.23"

  on_macos do
    on_arm do
      url "https://github.com/neoighodaro/lid/releases/download/v0.0.23/lid-v0.0.23-darwin-arm64.tar.gz"
      sha256 "b282ffbc59b073d907355528d0f387fa659aea62fdb34ec78dc26c0a29e01479"
    end
    on_intel do
      url "https://github.com/neoighodaro/lid/releases/download/v0.0.23/lid-v0.0.23-darwin-amd64.tar.gz"
      sha256 "ca509018b9f80cd60afe92b8e676c9f6d4a9dd53d80a8d7d16577711203b55f3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/neoighodaro/lid/releases/download/v0.0.23/lid-v0.0.23-linux-arm64.tar.gz"
      sha256 "7ed19c03343e076e63b88431fa58535c11b90cecf93ee2d05710981a97f6ec72"
    end
    on_intel do
      url "https://github.com/neoighodaro/lid/releases/download/v0.0.23/lid-v0.0.23-linux-amd64.tar.gz"
      sha256 "7e3f3f5613025dc9e3a2a7345502913943eb7de63e63b9cfe8cffdd70dc50483"
    end
  end

  def install
    bin.install "lid"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lid --version")
  end
end
