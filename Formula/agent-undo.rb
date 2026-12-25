class AgentUndo < Formula
  desc "Snapshot and restore your project folder around AI coding agents"
  homepage "https://github.com/abdelrahmanwesamgad/agent-undo"
  version "0.1.13"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/abdelrahmanwesamgad/agent-undo/releases/download/v0.1.13/agent-undo-aarch64-apple-darwin.tar.gz"
      sha256 "f68bda3845de71affeaccab7e5d0cfc35f4d96116240790dde2eacbac27af833"
    end
    on_intel do
      url "https://github.com/abdelrahmanwesamgad/agent-undo/releases/download/v0.1.13/agent-undo-x86_64-apple-darwin.tar.gz"
      sha256 "ab44306ff1a4db6d5124e6aaac4a99a2a4ba025d8f85f95e5ecfb5524a73e31d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/abdelrahmanwesamgad/agent-undo/releases/download/v0.1.13/agent-undo-x86_64-unknown-linux-musl.tar.gz"
      sha256 "064736eab3f524c22d6a8b5c0969200cd2375eac809eb74e619985cf0bb1c349"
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
