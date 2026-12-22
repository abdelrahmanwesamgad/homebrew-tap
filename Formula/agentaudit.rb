class Agentaudit < Formula
  desc "Check a repo for hidden auto-run tasks, hooks and risky agent settings"
  homepage "https://github.com/abdelrahmanwesamgad/agentaudit"
  version "0.1.15"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/abdelrahmanwesamgad/agentaudit/releases/download/v0.1.15/agentaudit-aarch64-apple-darwin.tar.gz"
      sha256 "e545401681b32ed16428235d07a6b28bf65f45f823a2507356c9a4ea2703986b"
    end
    on_intel do
      url "https://github.com/abdelrahmanwesamgad/agentaudit/releases/download/v0.1.15/agentaudit-x86_64-apple-darwin.tar.gz"
      sha256 "857b5024dcbfa2adc152783fca03ef475b27a1859ad0434603850d7fb49a9b39"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/abdelrahmanwesamgad/agentaudit/releases/download/v0.1.15/agentaudit-x86_64-unknown-linux-musl.tar.gz"
      sha256 "fc5b707ef1ce420059855f73ba72eb40735b2c44d7c6a690197028624ac166aa"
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
