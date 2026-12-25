class Postscan < Formula
  desc "Find dangerous npm install scripts before you approve them"
  homepage "https://github.com/abdelrahmanwesamgad/postscan"
  version "0.1.25"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/abdelrahmanwesamgad/postscan/releases/download/v0.1.25/postscan-aarch64-apple-darwin.tar.gz"
      sha256 "caef086d9b6b8a25acf98a0e38570de7fc5c390e3962c6753ae8de878f6855a4"
    end
    on_intel do
      url "https://github.com/abdelrahmanwesamgad/postscan/releases/download/v0.1.25/postscan-x86_64-apple-darwin.tar.gz"
      sha256 "98302c77bb492e15d7a8fbfe1c9f35588b5e2ae19decf7df12eec50be3e8be44"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/abdelrahmanwesamgad/postscan/releases/download/v0.1.25/postscan-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f4e820574e8f67f83a2d1aac4ed4c5aa0428319e5eee6d521f89c468f4c8cdfa"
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
