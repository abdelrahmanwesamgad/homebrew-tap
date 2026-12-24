class AgentUndo < Formula
  desc "Snapshot and restore your project folder around AI coding agents"
  homepage "https://github.com/abdelrahmanwesamgad/agent-undo"
  version "0.1.11"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/abdelrahmanwesamgad/agent-undo/releases/download/v0.1.11/agent-undo-aarch64-apple-darwin.tar.gz"
      sha256 "a778110c81634b709e5df828974afcdbb78a7f87076bb499acb995c5175d3cba"
    end
    on_intel do
      url "https://github.com/abdelrahmanwesamgad/agent-undo/releases/download/v0.1.11/agent-undo-x86_64-apple-darwin.tar.gz"
      sha256 "fa258922624ee3ba1703993262c88771482676d39d0ee8a5001e756ae454e961"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/abdelrahmanwesamgad/agent-undo/releases/download/v0.1.11/agent-undo-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6c3f596f08ce4ce91674bbfddb7ceeb019734abf3e9766b9199830dbab532624"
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
