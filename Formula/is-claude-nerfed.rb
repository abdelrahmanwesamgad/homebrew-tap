class IsClaudeNerfed < Formula
  desc "Compare your last week of Claude Code sessions with the month before"
  homepage "https://github.com/abdelrahmanwesamgad/is-claude-nerfed"
  version "0.1.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/abdelrahmanwesamgad/is-claude-nerfed/releases/download/v0.1.4/is-claude-nerfed-aarch64-apple-darwin.tar.gz"
      sha256 "51114797a9f6868c5dd9f0be7fb9c112ed3273ce2c10e4918ec3eca2245383c5"
    end
    on_intel do
      url "https://github.com/abdelrahmanwesamgad/is-claude-nerfed/releases/download/v0.1.4/is-claude-nerfed-x86_64-apple-darwin.tar.gz"
      sha256 "4fb9992eb701c3c792265ae34f91ee44691a813f621e3700e92f175f2b425bdc"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/abdelrahmanwesamgad/is-claude-nerfed/releases/download/v0.1.4/is-claude-nerfed-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0bbf11e6804244792b5ac10a024ffecd7710622ae618871701de6217718690b6"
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
