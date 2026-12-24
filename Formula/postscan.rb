class Postscan < Formula
  desc "Find dangerous npm install scripts before you approve them"
  homepage "https://github.com/abdelrahmanwesamgad/postscan"
  version "0.1.24"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/abdelrahmanwesamgad/postscan/releases/download/v0.1.24/postscan-aarch64-apple-darwin.tar.gz"
      sha256 "434865722312cc3bb83f8e8598483957841e91595208c70463eb9e17aa42d4e4"
    end
    on_intel do
      url "https://github.com/abdelrahmanwesamgad/postscan/releases/download/v0.1.24/postscan-x86_64-apple-darwin.tar.gz"
      sha256 "7d1864c1356f4008fb7285d928bf52f9aa6adc628618439893c50faa0c0678b3"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/abdelrahmanwesamgad/postscan/releases/download/v0.1.24/postscan-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6b5b1b54e29aabc1f9ebcacd9f839c536ca89653f44e85812c70701bbe179611"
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
