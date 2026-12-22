class Postscan < Formula
  desc "Find dangerous npm install scripts before you approve them"
  homepage "https://github.com/abdelrahmanwesamgad/postscan"
  version "0.1.11"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/abdelrahmanwesamgad/postscan/releases/download/v0.1.11/postscan-aarch64-apple-darwin.tar.gz"
      sha256 "a5444bf69134bf0c6ff025ed1bad790ec7411d47789ff57c83572dfae109e61c"
    end
    on_intel do
      url "https://github.com/abdelrahmanwesamgad/postscan/releases/download/v0.1.11/postscan-x86_64-apple-darwin.tar.gz"
      sha256 "564a5956858ceee18ef8a3b0dba4e8704accacc432cba0f5f8580e7501d08fad"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/abdelrahmanwesamgad/postscan/releases/download/v0.1.11/postscan-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e67cf8357c24d175756c23c7f18771aa56e75e4c63801e67a32abe1664e7021d"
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
