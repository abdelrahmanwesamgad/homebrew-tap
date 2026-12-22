class Agentaudit < Formula
  desc "Check a repo for hidden auto-run tasks, hooks and risky agent settings"
  homepage "https://github.com/abdelrahmanwesamgad/agentaudit"
  version "0.1.18"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/abdelrahmanwesamgad/agentaudit/releases/download/v0.1.18/agentaudit-aarch64-apple-darwin.tar.gz"
      sha256 "aac923f6461ba7908a7ad1f4b300d39d428a643bb1ce7c392b7d65557a387991"
    end
    on_intel do
      url "https://github.com/abdelrahmanwesamgad/agentaudit/releases/download/v0.1.18/agentaudit-x86_64-apple-darwin.tar.gz"
      sha256 "1c96134d08bc55242ecc4b5d4a5904a05afa7b1c1c94a610afdde566f37af4f0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/abdelrahmanwesamgad/agentaudit/releases/download/v0.1.18/agentaudit-x86_64-unknown-linux-musl.tar.gz"
      sha256 "13908626804530902c9f88861e9eac18973407b3b4c83104bf4b37258b9f39b5"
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
