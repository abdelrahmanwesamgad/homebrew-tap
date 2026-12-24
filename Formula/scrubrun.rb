class Scrubrun < Formula
  desc "Keep your API keys out of your AI agent's chat"
  homepage "https://github.com/abdelrahmanwesamgad/scrubrun"
  version "0.1.11"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/abdelrahmanwesamgad/scrubrun/releases/download/v0.1.11/scrubrun-aarch64-apple-darwin.tar.gz"
      sha256 "88f3f66ec28158dec754637e65b6140fc67addde2c62e151bdb5136525905b89"
    end
    on_intel do
      url "https://github.com/abdelrahmanwesamgad/scrubrun/releases/download/v0.1.11/scrubrun-x86_64-apple-darwin.tar.gz"
      sha256 "e2f6d66a618363da7355eb0156d8217e6b10d80a14588926dc65ef3ad8fe5596"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/abdelrahmanwesamgad/scrubrun/releases/download/v0.1.11/scrubrun-x86_64-unknown-linux-musl.tar.gz"
      sha256 "40077daaa65fc1d2c3edf4b9f7d1dd6f516210f8170239ac9145ef331b22b97f"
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
