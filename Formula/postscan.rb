class Postscan < Formula
  desc "Find dangerous npm install scripts before you approve them"
  homepage "https://github.com/abdelrahmanwesamgad/postscan"
  version "0.1.12"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/abdelrahmanwesamgad/postscan/releases/download/v0.1.12/postscan-aarch64-apple-darwin.tar.gz"
      sha256 "e0994a8830680187a3b49fb735dbc62cb58d73801aa68ccc373c194e67a30cfc"
    end
    on_intel do
      url "https://github.com/abdelrahmanwesamgad/postscan/releases/download/v0.1.12/postscan-x86_64-apple-darwin.tar.gz"
      sha256 "98a4e4f1f2c99aadbe9e44c6c31ac152de7a947eeb1bffc0309b711f419b0ca0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/abdelrahmanwesamgad/postscan/releases/download/v0.1.12/postscan-x86_64-unknown-linux-musl.tar.gz"
      sha256 "becaae048030131ed9979969525d61966e9f09fc59a301f39e1dadde6f45554c"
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
