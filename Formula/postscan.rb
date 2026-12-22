class Postscan < Formula
  desc "Find dangerous npm install scripts before you approve them"
  homepage "https://github.com/abdelrahmanwesamgad/postscan"
  version "0.1.19"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/abdelrahmanwesamgad/postscan/releases/download/v0.1.19/postscan-aarch64-apple-darwin.tar.gz"
      sha256 "ac51761d2d230a201dd38ad0ff5c6f27b7d4851739918f7d2dce25d1341b40ec"
    end
    on_intel do
      url "https://github.com/abdelrahmanwesamgad/postscan/releases/download/v0.1.19/postscan-x86_64-apple-darwin.tar.gz"
      sha256 "f7297263844751bb67bd088a17de6952216317e27c356597b09f2c1c44df2ed6"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/abdelrahmanwesamgad/postscan/releases/download/v0.1.19/postscan-x86_64-unknown-linux-musl.tar.gz"
      sha256 "83590f34b0020554f02d53d9c57f7f47506532041a8bbcec30a9d7f2acde5161"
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
