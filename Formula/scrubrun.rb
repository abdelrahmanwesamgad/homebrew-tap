class Scrubrun < Formula
  desc "Keep your API keys out of your AI agent's chat"
  homepage "https://github.com/abdelrahmanwesamgad/scrubrun"
  version "0.1.10"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/abdelrahmanwesamgad/scrubrun/releases/download/v0.1.10/scrubrun-aarch64-apple-darwin.tar.gz"
      sha256 "a2f295d3e41b8d78b6728ecc62c5d0ddc2c590d4ff4a59fa1f16ef0ed512dd33"
    end
    on_intel do
      url "https://github.com/abdelrahmanwesamgad/scrubrun/releases/download/v0.1.10/scrubrun-x86_64-apple-darwin.tar.gz"
      sha256 "17ed02a83c7da31cf797be9935228a598b22655e4473fb90bf529b927ac22e83"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/abdelrahmanwesamgad/scrubrun/releases/download/v0.1.10/scrubrun-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a145aa4610894e2094d493de1d135fd2f2fbd34ba0b76fb81b127b34017f110f"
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
