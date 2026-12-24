class AgentUndo < Formula
  desc "Snapshot and restore your project folder around AI coding agents"
  homepage "https://github.com/abdelrahmanwesamgad/agent-undo"
  version "0.1.10"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/abdelrahmanwesamgad/agent-undo/releases/download/v0.1.10/agent-undo-aarch64-apple-darwin.tar.gz"
      sha256 "0d43dc3be7296e44c2e4bfa844b939b7d6081cddf99885deaf5dff410e45c62d"
    end
    on_intel do
      url "https://github.com/abdelrahmanwesamgad/agent-undo/releases/download/v0.1.10/agent-undo-x86_64-apple-darwin.tar.gz"
      sha256 "3a40f2abc3621e8425c3a2af4a538518beee1544cc4ff710522fd693fd13a25a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/abdelrahmanwesamgad/agent-undo/releases/download/v0.1.10/agent-undo-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c22c3d09c7ec2dc2bd7f80dc756a398d81a473f7640d3bd7e0bd42dc5e527bb9"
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
