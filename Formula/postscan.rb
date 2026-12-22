class Postscan < Formula
  desc "Find dangerous npm install scripts before you approve them"
  homepage "https://github.com/abdelrahmanwesamgad/postscan"
  version "0.1.13"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/abdelrahmanwesamgad/postscan/releases/download/v0.1.13/postscan-aarch64-apple-darwin.tar.gz"
      sha256 "c4ac1df118cb9599a82bac0a05cc868b5fbdd285f1329abe72c19905caa60b44"
    end
    on_intel do
      url "https://github.com/abdelrahmanwesamgad/postscan/releases/download/v0.1.13/postscan-x86_64-apple-darwin.tar.gz"
      sha256 "f21e3bb26a496454f5ed45c3ebcf8eca383f6b6f5d8b5d82cfa2338c0382a705"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/abdelrahmanwesamgad/postscan/releases/download/v0.1.13/postscan-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9753521a06172c4c89196eef7bb16c681a409d07c12590d30539744b8537a4cb"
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
