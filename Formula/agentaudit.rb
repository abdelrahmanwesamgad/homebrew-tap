class Agentaudit < Formula
  desc "Check a repo for hidden auto-run tasks, hooks and risky agent settings"
  homepage "https://github.com/abdelrahmanwesamgad/agentaudit"
  version "0.1.13"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/abdelrahmanwesamgad/agentaudit/releases/download/v0.1.13/agentaudit-aarch64-apple-darwin.tar.gz"
      sha256 "6d4abce395cb3db5e8d8d66d0ffe90a8464c15ef9a5cc6da5544c063978b31ad"
    end
    on_intel do
      url "https://github.com/abdelrahmanwesamgad/agentaudit/releases/download/v0.1.13/agentaudit-x86_64-apple-darwin.tar.gz"
      sha256 "a80ea770de01c91c03aba48445bdcd585bbea79daff9d43a22c6b4be61ac5a00"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/abdelrahmanwesamgad/agentaudit/releases/download/v0.1.13/agentaudit-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8576731b71ad6c1c89f23c841bae4d67d8b3e0d0f7806bf7e3da97e80c90818b"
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
