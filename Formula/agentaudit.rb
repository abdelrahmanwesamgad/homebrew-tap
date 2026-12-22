class Agentaudit < Formula
  desc "Check a repo for hidden auto-run tasks, hooks and risky agent settings"
  homepage "https://github.com/abdelrahmanwesamgad/agentaudit"
  version "0.1.16"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/abdelrahmanwesamgad/agentaudit/releases/download/v0.1.16/agentaudit-aarch64-apple-darwin.tar.gz"
      sha256 "803a755c4b7024f66936590650b6013fad932bb46ed6143a60414af219927488"
    end
    on_intel do
      url "https://github.com/abdelrahmanwesamgad/agentaudit/releases/download/v0.1.16/agentaudit-x86_64-apple-darwin.tar.gz"
      sha256 "17168de196a0a19257a7d84e07386d85903b15cc0a6dc0e10ce07d01b04df85c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/abdelrahmanwesamgad/agentaudit/releases/download/v0.1.16/agentaudit-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7eb61cbac86febfaf5fae4a12d2527ad5d9862d33cdacaad9e7332fbb23fbc0d"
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
