class AgentUndo < Formula
  desc "Snapshot and restore your project folder around AI coding agents"
  homepage "https://github.com/abdelrahmanwesamgad/agent-undo"
  version "0.1.9"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/abdelrahmanwesamgad/agent-undo/releases/download/v0.1.9/agent-undo-aarch64-apple-darwin.tar.gz"
      sha256 "28ea2082d1d990a8428d50de159ea27b98b041f4623a89ebee901e42146770b6"
    end
    on_intel do
      url "https://github.com/abdelrahmanwesamgad/agent-undo/releases/download/v0.1.9/agent-undo-x86_64-apple-darwin.tar.gz"
      sha256 "f3b7bd088dbbd73e72f4e9b247df7f5df977ae619835f47835a4755edc9691b5"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/abdelrahmanwesamgad/agent-undo/releases/download/v0.1.9/agent-undo-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1939387bc5c7534db84d1c2246e5f2da5a9d6fdbe7cadba8df709e2c4989f8f4"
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
