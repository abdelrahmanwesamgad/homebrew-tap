class IsClaudeNerfed < Formula
  desc "Compare your last week of Claude Code sessions with the month before"
  homepage "https://github.com/abdelrahmanwesamgad/is-claude-nerfed"
  version "0.1.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/abdelrahmanwesamgad/is-claude-nerfed/releases/download/v0.1.5/is-claude-nerfed-aarch64-apple-darwin.tar.gz"
      sha256 "1654571025ce6762ff342139f0580b48f28ad5e52fe7ddf875d94ff73ae929e4"
    end
    on_intel do
      url "https://github.com/abdelrahmanwesamgad/is-claude-nerfed/releases/download/v0.1.5/is-claude-nerfed-x86_64-apple-darwin.tar.gz"
      sha256 "8b5dacfc399f5b8c2072b2d37e5898c9dc48f62d2ea0bcc097efc4608024f5fd"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/abdelrahmanwesamgad/is-claude-nerfed/releases/download/v0.1.5/is-claude-nerfed-x86_64-unknown-linux-musl.tar.gz"
      sha256 "dc9c3454dbd4253eccf4d40a701aee09bbfce59e52606b1e2a353c28874d7ba5"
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
