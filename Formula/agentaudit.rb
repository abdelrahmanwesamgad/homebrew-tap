class Agentaudit < Formula
  desc "Check a repo for hidden auto-run tasks, hooks and risky agent settings"
  homepage "https://github.com/abdelrahmanwesamgad/agentaudit"
  version "0.1.27"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/abdelrahmanwesamgad/agentaudit/releases/download/v0.1.27/agentaudit-aarch64-apple-darwin.tar.gz"
      sha256 "b21666cbbe40bcf55620836e15857f572989bb71a5b822048afd20257cdc2219"
    end
    on_intel do
      url "https://github.com/abdelrahmanwesamgad/agentaudit/releases/download/v0.1.27/agentaudit-x86_64-apple-darwin.tar.gz"
      sha256 "7921ffb80cc5c52aeca71d0779cfd06fa20f33feecbfaa1bf2c5ba1120ed1f84"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/abdelrahmanwesamgad/agentaudit/releases/download/v0.1.27/agentaudit-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f5a7113a382f30027328962bcbf3e48da95ebd3ecfffec9b28dfe6f4b42db5ba"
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
