class Postscan < Formula
  desc "Find dangerous npm install scripts before you approve them"
  homepage "https://github.com/abdelrahmanwesamgad/postscan"
  version "0.1.22"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/abdelrahmanwesamgad/postscan/releases/download/v0.1.22/postscan-aarch64-apple-darwin.tar.gz"
      sha256 "df2b393997870bb8211f8099455bf2ee20c55a3c5ccace5b2b573a8966a8b485"
    end
    on_intel do
      url "https://github.com/abdelrahmanwesamgad/postscan/releases/download/v0.1.22/postscan-x86_64-apple-darwin.tar.gz"
      sha256 "b42efae0defb07e87d5114c44fff7089e9d4c9e95da938ff07b97c55d2711297"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/abdelrahmanwesamgad/postscan/releases/download/v0.1.22/postscan-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8d89d0b92d506a72d846af750d6afe34120c4481151900e14cb7ab4eba8eea5e"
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
