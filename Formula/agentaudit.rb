class Agentaudit < Formula
  desc "Check a repo for hidden auto-run tasks, hooks and risky agent settings"
  homepage "https://github.com/abdelrahmanwesamgad/agentaudit"
  version "0.1.22"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/abdelrahmanwesamgad/agentaudit/releases/download/v0.1.22/agentaudit-aarch64-apple-darwin.tar.gz"
      sha256 "f928dbbd8891366ad8ea55b6ee8236b88345530b08c6e2c91942f7e84e4dac67"
    end
    on_intel do
      url "https://github.com/abdelrahmanwesamgad/agentaudit/releases/download/v0.1.22/agentaudit-x86_64-apple-darwin.tar.gz"
      sha256 "8b33726ce49b45399c7f68bd991203b4fbd067f0959b7d54cf8e1948d49e26ca"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/abdelrahmanwesamgad/agentaudit/releases/download/v0.1.22/agentaudit-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c47ef9ec36e6575302b20925605e89cac22963d4915a1e623f721d538bb7efcc"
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
