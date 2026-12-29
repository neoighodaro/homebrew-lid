class Lid < Formula
  desc "Run coding agents in a sandbox set up for your project"
  homepage "https://github.com/neoighodaro/lid"
  version "0.0.18"

  on_macos do
    on_arm do
      url "https://github.com/neoighodaro/lid/releases/download/v0.0.18/lid-v0.0.18-darwin-arm64.tar.gz"
      sha256 "05d2eb298a886f594acf0dfd57dc318eb59b649352011d6f368c86dffb409e02"
    end
    on_intel do
      url "https://github.com/neoighodaro/lid/releases/download/v0.0.18/lid-v0.0.18-darwin-amd64.tar.gz"
      sha256 "25882e7232298d1336eaabfbbc96b1cbdea158464426cf5121e86bc6d32070b5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/neoighodaro/lid/releases/download/v0.0.18/lid-v0.0.18-linux-arm64.tar.gz"
      sha256 "a725e2f34b44c8bccbf40673a3884a1dfe27996d1f8df95b6fb64825c00c348b"
    end
    on_intel do
      url "https://github.com/neoighodaro/lid/releases/download/v0.0.18/lid-v0.0.18-linux-amd64.tar.gz"
      sha256 "23670127864e7034f3c0ddc0e3627a313274b420204e6aa7d2d364488bdfc32e"
    end
  end

  def install
    bin.install "lid"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lid --version")
  end
end
