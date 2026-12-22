class Postscan < Formula
  desc "Find dangerous npm install scripts before you approve them"
  homepage "https://github.com/abdelrahmanwesamgad/postscan"
  version "0.1.15"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/abdelrahmanwesamgad/postscan/releases/download/v0.1.15/postscan-aarch64-apple-darwin.tar.gz"
      sha256 "eb24f44647af4a44671654f40cff9da7bb097b682505aab6214bf0423cea1df0"
    end
    on_intel do
      url "https://github.com/abdelrahmanwesamgad/postscan/releases/download/v0.1.15/postscan-x86_64-apple-darwin.tar.gz"
      sha256 "23fd9541fe544d02b371803fc0761bd7b8573f9db0cd61e213374772107f70a8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/abdelrahmanwesamgad/postscan/releases/download/v0.1.15/postscan-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6e8e0149bc3545cc5d6118082bf224003767e669b73bed5473868e25d1ded2f9"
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
