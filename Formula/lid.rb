class Lid < Formula
  desc "Run coding agents in a sandbox set up for your project"
  homepage "https://github.com/neoighodaro/lid"
  version "0.0.22"

  on_macos do
    on_arm do
      url "https://github.com/neoighodaro/lid/releases/download/v0.0.22/lid-v0.0.22-darwin-arm64.tar.gz"
      sha256 "8a92e15ebcc5017c7404232ea573168b3ffd1f02d3e7fb11e0b2444acdf96ab1"
    end
    on_intel do
      url "https://github.com/neoighodaro/lid/releases/download/v0.0.22/lid-v0.0.22-darwin-amd64.tar.gz"
      sha256 "336a0ec083cf1081e29adbc412423ab4b0b0f53c29030b2033848f122b3e1c9e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/neoighodaro/lid/releases/download/v0.0.22/lid-v0.0.22-linux-arm64.tar.gz"
      sha256 "2a964d36409b58da7b840d12a48b1ab3e5e62c8923632f1da4af40eaeba4af01"
    end
    on_intel do
      url "https://github.com/neoighodaro/lid/releases/download/v0.0.22/lid-v0.0.22-linux-amd64.tar.gz"
      sha256 "0e2e5ec32f38b6b04a4b2b1e4df6c046a5b94042192dda2e126442cc9d38d8a6"
    end
  end

  def install
    bin.install "lid"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lid --version")
  end
end
