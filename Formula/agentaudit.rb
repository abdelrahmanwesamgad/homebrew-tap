class Agentaudit < Formula
  desc "Check a repo for hidden auto-run tasks, hooks and risky agent settings"
  homepage "https://github.com/abdelrahmanwesamgad/agentaudit"
  version "0.1.17"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/abdelrahmanwesamgad/agentaudit/releases/download/v0.1.17/agentaudit-aarch64-apple-darwin.tar.gz"
      sha256 "57d30b1ff094b3fc826a800c91f7bef2b536eae34b115339400d9de8d2180b3c"
    end
    on_intel do
      url "https://github.com/abdelrahmanwesamgad/agentaudit/releases/download/v0.1.17/agentaudit-x86_64-apple-darwin.tar.gz"
      sha256 "aaa05b7b4480d9ae955c4386f1d9dd377617b2ee42df83c3acea42c62568b3af"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/abdelrahmanwesamgad/agentaudit/releases/download/v0.1.17/agentaudit-x86_64-unknown-linux-musl.tar.gz"
      sha256 "62f19528761dc11b5c684a52fcc040e9d8b1b5f9a5a506a8ac797c13a7fbc483"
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
