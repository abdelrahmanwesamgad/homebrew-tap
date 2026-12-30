class Agentaudit < Formula
  desc "Check a repo for hidden auto-run tasks, hooks and risky agent settings"
  homepage "https://github.com/abdelrahmanwesamgad/agentaudit"
  version "0.1.33"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/abdelrahmanwesamgad/agentaudit/releases/download/v0.1.33/agentaudit-aarch64-apple-darwin.tar.gz"
      sha256 "0c446f7f790f0eb44319e39bf3d116e62b8996b43cdc1a9f1912d15cd1d6bdac"
    end
    on_intel do
      url "https://github.com/abdelrahmanwesamgad/agentaudit/releases/download/v0.1.33/agentaudit-x86_64-apple-darwin.tar.gz"
      sha256 "bfe29b66b0782b42d1e1864769d71fbe284397227c11edae4931821342d45860"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/abdelrahmanwesamgad/agentaudit/releases/download/v0.1.33/agentaudit-x86_64-unknown-linux-musl.tar.gz"
      sha256 "77e09bb9fc05e5f200ec9aef92086a2d2a2b7db33988e674191d2b48ebe1b19b"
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
