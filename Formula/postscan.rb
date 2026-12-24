class Postscan < Formula
  desc "Find dangerous npm install scripts before you approve them"
  homepage "https://github.com/abdelrahmanwesamgad/postscan"
  version "0.1.23"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/abdelrahmanwesamgad/postscan/releases/download/v0.1.23/postscan-aarch64-apple-darwin.tar.gz"
      sha256 "8b53f830895bddfa3225799890dfa834ca91e572a3c5fad5a34e05d1615fbd5c"
    end
    on_intel do
      url "https://github.com/abdelrahmanwesamgad/postscan/releases/download/v0.1.23/postscan-x86_64-apple-darwin.tar.gz"
      sha256 "6c9f75bd6d5f4a3136c7462b5af5f0d42e17fd759bc812da9af23b0de50e21c9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/abdelrahmanwesamgad/postscan/releases/download/v0.1.23/postscan-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4153cc649f6cea9b715aabe60403a459c9fd652af493b19bf3efc602650a3634"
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
