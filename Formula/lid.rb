class Lid < Formula
  desc "Run coding agents in a sandbox set up for your project"
  homepage "https://github.com/neoighodaro/lid"
  version "0.0.24"

  on_macos do
    on_arm do
      url "https://github.com/neoighodaro/lid/releases/download/v0.0.24/lid-v0.0.24-darwin-arm64.tar.gz"
      sha256 "ae7b8793b402e326074b50e8ced63e466f917dc206e8276ea6198c7e310ee3fb"
    end
    on_intel do
      url "https://github.com/neoighodaro/lid/releases/download/v0.0.24/lid-v0.0.24-darwin-amd64.tar.gz"
      sha256 "414b05f143a8dcd65135567a69506b8875da3a2e8bb15f245ef5988eb1251a48"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/neoighodaro/lid/releases/download/v0.0.24/lid-v0.0.24-linux-arm64.tar.gz"
      sha256 "2f1c909b160da36e2945a2ff5224a2a4beb1feabcb88cca22bf28663dc3ff1c8"
    end
    on_intel do
      url "https://github.com/neoighodaro/lid/releases/download/v0.0.24/lid-v0.0.24-linux-amd64.tar.gz"
      sha256 "5a0a5853d84146e49f732231945d0e0f35f3877bb382f17e5d73ce1fd73f98a3"
    end
  end

  def install
    bin.install "lid"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lid --version")
  end
end
