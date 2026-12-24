class Agentaudit < Formula
  desc "Check a repo for hidden auto-run tasks, hooks and risky agent settings"
  homepage "https://github.com/abdelrahmanwesamgad/agentaudit"
  version "0.1.26"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/abdelrahmanwesamgad/agentaudit/releases/download/v0.1.26/agentaudit-aarch64-apple-darwin.tar.gz"
      sha256 "91e1e432fb84d5fd7c79c4638072ed99b6eec08d61e7a2c584c5ff23e152e9d2"
    end
    on_intel do
      url "https://github.com/abdelrahmanwesamgad/agentaudit/releases/download/v0.1.26/agentaudit-x86_64-apple-darwin.tar.gz"
      sha256 "8801ffdb22e35811922ab3fb2be32b76b1c52f2218425e21be9da2267e1cf5cb"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/abdelrahmanwesamgad/agentaudit/releases/download/v0.1.26/agentaudit-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7cd2f74255376571c944c0a24b8387b7366626f20ad7c9a28db18a492dcf3307"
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
