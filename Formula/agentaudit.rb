class Agentaudit < Formula
  desc "Check a repo for hidden auto-run tasks, hooks and risky agent settings"
  homepage "https://github.com/abdelrahmanwesamgad/agentaudit"
  version "0.1.20"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/abdelrahmanwesamgad/agentaudit/releases/download/v0.1.20/agentaudit-aarch64-apple-darwin.tar.gz"
      sha256 "429ab3560ef8370ffcc2d4554555dd5dc6dcd7481ea26203ae735693a6c54a7a"
    end
    on_intel do
      url "https://github.com/abdelrahmanwesamgad/agentaudit/releases/download/v0.1.20/agentaudit-x86_64-apple-darwin.tar.gz"
      sha256 "d248084999bb92333ea583494c3c00997421cc33743d908dc50e37bf9be15743"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/abdelrahmanwesamgad/agentaudit/releases/download/v0.1.20/agentaudit-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2dd76f232ff7c1fbcedfa35b02409a6946bb40622f87e23b94232034a320e143"
    end
    depends_on arch: :x86_64
  end

  def install
    bin.install "agentaudit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/agentaudit --version")
  end
end
