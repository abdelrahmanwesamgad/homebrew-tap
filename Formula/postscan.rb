class Postscan < Formula
  desc "Find dangerous npm install scripts before you approve them"
  homepage "https://github.com/abdelrahmanwesamgad/postscan"
  version "0.1.16"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/abdelrahmanwesamgad/postscan/releases/download/v0.1.16/postscan-aarch64-apple-darwin.tar.gz"
      sha256 "5c21dd3430e83a8cf0622d4988f9c39f3eb99886f092f38728ed8e685967304e"
    end
    on_intel do
      url "https://github.com/abdelrahmanwesamgad/postscan/releases/download/v0.1.16/postscan-x86_64-apple-darwin.tar.gz"
      sha256 "30c77f125d3926b60f3566b32b1551c9b932aa6546c7ff80aa3c7c607430ce47"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/abdelrahmanwesamgad/postscan/releases/download/v0.1.16/postscan-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8272eddabb3d9b65728eab383a3b82763db6c8e72d83b9bd578af180de663e2c"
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
