class Scrubrun < Formula
  desc "Keep your API keys out of your AI agent's chat"
  homepage "https://github.com/abdelrahmanwesamgad/scrubrun"
  version "0.1.15"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/abdelrahmanwesamgad/scrubrun/releases/download/v0.1.15/scrubrun-aarch64-apple-darwin.tar.gz"
      sha256 "39faadef579940f9f6cb3ff3134454c74213cba38f8ab70e3c215e5a90764803"
    end
    on_intel do
      url "https://github.com/abdelrahmanwesamgad/scrubrun/releases/download/v0.1.15/scrubrun-x86_64-apple-darwin.tar.gz"
      sha256 "e23b7acefad0a3833f68f578e9833b2a30f1ee37450e91039ebba3a6cce3cb58"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/abdelrahmanwesamgad/scrubrun/releases/download/v0.1.15/scrubrun-x86_64-unknown-linux-musl.tar.gz"
      sha256 "38e7b24ed9ac2b5652064f98b85981ea2065d9df06bd8d9ae24033f4182ec4f7"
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
