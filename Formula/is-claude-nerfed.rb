class IsClaudeNerfed < Formula
  desc "Compare your last week of Claude Code sessions with the month before"
  homepage "https://github.com/abdelrahmanwesamgad/is-claude-nerfed"
  version "0.1.7"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/abdelrahmanwesamgad/is-claude-nerfed/releases/download/v0.1.7/is-claude-nerfed-aarch64-apple-darwin.tar.gz"
      sha256 "a2811f1e4cc9f9578ac349d645a348d070c0f43bf318bfe97d6e746907c0b2df"
    end
    on_intel do
      url "https://github.com/abdelrahmanwesamgad/is-claude-nerfed/releases/download/v0.1.7/is-claude-nerfed-x86_64-apple-darwin.tar.gz"
      sha256 "1471b51511c0db9ff920d6f257e6364a2b7ebca1c453fba40f7e158fc449b578"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/abdelrahmanwesamgad/is-claude-nerfed/releases/download/v0.1.7/is-claude-nerfed-x86_64-unknown-linux-musl.tar.gz"
      sha256 "617d80c0a0407865dfc27c6571f2aea62d5abe0238bd061dce7351c58056506a"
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
