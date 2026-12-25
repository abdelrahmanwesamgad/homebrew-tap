class Agentaudit < Formula
  desc "Check a repo for hidden auto-run tasks, hooks and risky agent settings"
  homepage "https://github.com/abdelrahmanwesamgad/agentaudit"
  version "0.1.29"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/abdelrahmanwesamgad/agentaudit/releases/download/v0.1.29/agentaudit-aarch64-apple-darwin.tar.gz"
      sha256 "4e9e8d3812f2b340c688fe80d26bcd8ca7d7b2b2f62a3e6f45ded5eaa18ad8b0"
    end
    on_intel do
      url "https://github.com/abdelrahmanwesamgad/agentaudit/releases/download/v0.1.29/agentaudit-x86_64-apple-darwin.tar.gz"
      sha256 "0625e929dfb796532d2911e63762c65ea68a197768b3c06efc4823d80b431540"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/abdelrahmanwesamgad/agentaudit/releases/download/v0.1.29/agentaudit-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f329cc7904c72db247ee9378136e7f469ea9cbb0f109a44e3d305379710617f6"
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
