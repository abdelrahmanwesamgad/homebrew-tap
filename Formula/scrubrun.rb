class Scrubrun < Formula
  desc "Keep your API keys out of your AI agent's chat"
  homepage "https://github.com/abdelrahmanwesamgad/scrubrun"
  version "0.1.12"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/abdelrahmanwesamgad/scrubrun/releases/download/v0.1.12/scrubrun-aarch64-apple-darwin.tar.gz"
      sha256 "205e08692f160e78b0dbba021b33db8a8d7bb040e8a3459b90db9977b2c2a89e"
    end
    on_intel do
      url "https://github.com/abdelrahmanwesamgad/scrubrun/releases/download/v0.1.12/scrubrun-x86_64-apple-darwin.tar.gz"
      sha256 "37f581c60c2c457bcf6202a5dfea67fec317b51834bc64b4ad4ebc212cdd1095"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/abdelrahmanwesamgad/scrubrun/releases/download/v0.1.12/scrubrun-x86_64-unknown-linux-musl.tar.gz"
      sha256 "11d3c2544d86cd0b587dd7c1d158afa3d0a25e7409fa4e86f3f9e351965d5b25"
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
