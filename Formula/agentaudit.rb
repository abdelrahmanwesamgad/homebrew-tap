class Agentaudit < Formula
  desc "Check a repo for hidden auto-run tasks, hooks and risky agent settings"
  homepage "https://github.com/abdelrahmanwesamgad/agentaudit"
  version "0.1.21"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/abdelrahmanwesamgad/agentaudit/releases/download/v0.1.21/agentaudit-aarch64-apple-darwin.tar.gz"
      sha256 "06558715bc7b05b0999bb5fd5c151b46fe6c23072ad12bb2f8f1a5fcb3fba0e6"
    end
    on_intel do
      url "https://github.com/abdelrahmanwesamgad/agentaudit/releases/download/v0.1.21/agentaudit-x86_64-apple-darwin.tar.gz"
      sha256 "23762cf9f2ee17125eec9c82042aeab2a6e80688b482c8279a843e42eb3a6a04"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/abdelrahmanwesamgad/agentaudit/releases/download/v0.1.21/agentaudit-x86_64-unknown-linux-musl.tar.gz"
      sha256 "85e6450622726b95987a3459edf3709ee5c2a5004bad84c5fac8136a3f2e3062"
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
