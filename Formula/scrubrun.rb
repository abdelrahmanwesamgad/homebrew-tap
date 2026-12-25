class Scrubrun < Formula
  desc "Keep your API keys out of your AI agent's chat"
  homepage "https://github.com/abdelrahmanwesamgad/scrubrun"
  version "0.1.14"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/abdelrahmanwesamgad/scrubrun/releases/download/v0.1.14/scrubrun-aarch64-apple-darwin.tar.gz"
      sha256 "aa85916c40edb0c8538d58ff79ac77b07b68ccf3c006ff2a1863a0c72c91e6f8"
    end
    on_intel do
      url "https://github.com/abdelrahmanwesamgad/scrubrun/releases/download/v0.1.14/scrubrun-x86_64-apple-darwin.tar.gz"
      sha256 "8ae13ccbf2bee92846827d24e6fd8e7ebb0dbf66f3659debb8dfbfb21e44f6b1"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/abdelrahmanwesamgad/scrubrun/releases/download/v0.1.14/scrubrun-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0a9c1447d73a50a97c0d48253f464501e97d3cb7a05df7122204722f55b2d2f3"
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
