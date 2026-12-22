class Postscan < Formula
  desc "Find dangerous npm install scripts before you approve them"
  homepage "https://github.com/abdelrahmanwesamgad/postscan"
  version "0.1.18"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/abdelrahmanwesamgad/postscan/releases/download/v0.1.18/postscan-aarch64-apple-darwin.tar.gz"
      sha256 "1bf099f02b47415cd5aab25244dfa03f9f11ae83efa64813fe977caf18898288"
    end
    on_intel do
      url "https://github.com/abdelrahmanwesamgad/postscan/releases/download/v0.1.18/postscan-x86_64-apple-darwin.tar.gz"
      sha256 "a4265a6cad723b9faae030fa1127b0c8606ff22986a4b7fd1a5a6e7b7cf92edb"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/abdelrahmanwesamgad/postscan/releases/download/v0.1.18/postscan-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8d1c58a7bb74b7c70f71ff361ae3f28a43ed252c4f99a7c0800dd11c63d71185"
    end
    depends_on arch: :x86_64
  end

  def install
    bin.install "postscan"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/postscan --version")
  end
end
