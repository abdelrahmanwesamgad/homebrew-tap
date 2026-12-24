class AgentUndo < Formula
  desc "Snapshot and restore your project folder around AI coding agents"
  homepage "https://github.com/abdelrahmanwesamgad/agent-undo"
  version "0.1.12"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/abdelrahmanwesamgad/agent-undo/releases/download/v0.1.12/agent-undo-aarch64-apple-darwin.tar.gz"
      sha256 "a97395b1f182bd3096857e881f5c128f487703a77d206df632e6c8fd9b6630fc"
    end
    on_intel do
      url "https://github.com/abdelrahmanwesamgad/agent-undo/releases/download/v0.1.12/agent-undo-x86_64-apple-darwin.tar.gz"
      sha256 "c4b521f941c78f3fd8c80f326bd218d987329f4bd27381fb4feff849dd3dd625"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/abdelrahmanwesamgad/agent-undo/releases/download/v0.1.12/agent-undo-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ccd7ef749698d07cd0c9fa147b0a363361af3b4c4d8096184f47e333424665b8"
    end
    depends_on arch: :x86_64
  end

  def install
    bin.install "agent-undo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/agent-undo --version")
  end
end
