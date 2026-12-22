class Scrubrun < Formula
  desc "Keep your API keys out of your AI agent's chat"
  homepage "https://github.com/abdelrahmanwesamgad/scrubrun"
  version "0.1.9"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/abdelrahmanwesamgad/scrubrun/releases/download/v0.1.9/scrubrun-aarch64-apple-darwin.tar.gz"
      sha256 "e892cae812565f1b12a93355c448466f5f65b0ca680303d10c2924e0b46334f4"
    end
    on_intel do
      url "https://github.com/abdelrahmanwesamgad/scrubrun/releases/download/v0.1.9/scrubrun-x86_64-apple-darwin.tar.gz"
      sha256 "f8fbe92e8a1fd0a6ff968dccf57d82b31331f183689933d9eb94b4e4d0fc0e58"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/abdelrahmanwesamgad/scrubrun/releases/download/v0.1.9/scrubrun-x86_64-unknown-linux-musl.tar.gz"
      sha256 "30feb2b860b13c392fbe59272601e7fa329155f205c3fa5ab08365e1ff40d993"
    end
    depends_on arch: :x86_64
  end

  def install
    bin.install "scrubrun"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/scrubrun --version")
  end
end
