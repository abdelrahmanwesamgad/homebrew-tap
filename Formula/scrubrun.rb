class Scrubrun < Formula
  desc "Keep your API keys out of your AI agent's chat"
  homepage "https://github.com/abdelrahmanwesamgad/scrubrun"
  version "0.1.13"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/abdelrahmanwesamgad/scrubrun/releases/download/v0.1.13/scrubrun-aarch64-apple-darwin.tar.gz"
      sha256 "da66397470595d57793959a107bf81229bafa8d553d7fb167acf5b24c4e178b2"
    end
    on_intel do
      url "https://github.com/abdelrahmanwesamgad/scrubrun/releases/download/v0.1.13/scrubrun-x86_64-apple-darwin.tar.gz"
      sha256 "16153fd5a53926aa5bd62c086b4f2ab99375006b7e960e8ab300417befd7df8e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/abdelrahmanwesamgad/scrubrun/releases/download/v0.1.13/scrubrun-x86_64-unknown-linux-musl.tar.gz"
      sha256 "aaeeb6da19b7589402b595022058d0745ab547cb7120fd1ce3f9dbf12af5b715"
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
