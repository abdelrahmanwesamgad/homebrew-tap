class IsClaudeNerfed < Formula
  desc "Compare your last week of Claude Code sessions with the month before"
  homepage "https://github.com/abdelrahmanwesamgad/is-claude-nerfed"
  version "0.1.6"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/abdelrahmanwesamgad/is-claude-nerfed/releases/download/v0.1.6/is-claude-nerfed-aarch64-apple-darwin.tar.gz"
      sha256 "36d0d34e0905ae0fc554008a503a99c2ff86cd96ce59653c72fccdaa5983244c"
    end
    on_intel do
      url "https://github.com/abdelrahmanwesamgad/is-claude-nerfed/releases/download/v0.1.6/is-claude-nerfed-x86_64-apple-darwin.tar.gz"
      sha256 "eb3a62455c02fe45e69245a9bbf25517e4f59a960635541b793a37c2b054618c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/abdelrahmanwesamgad/is-claude-nerfed/releases/download/v0.1.6/is-claude-nerfed-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5f70bca77f01d0e7ec0810e7dbb1690a20b447e00e6eb378b769799be8da626f"
    end
    depends_on arch: :x86_64
  end

  def install
    bin.install "is-claude-nerfed"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/is-claude-nerfed --version")
  end
end
