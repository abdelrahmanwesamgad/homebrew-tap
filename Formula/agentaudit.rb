class Agentaudit < Formula
  desc "Check a repo for hidden auto-run tasks, hooks and risky agent settings"
  homepage "https://github.com/abdelrahmanwesamgad/agentaudit"
  version "0.1.28"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/abdelrahmanwesamgad/agentaudit/releases/download/v0.1.28/agentaudit-aarch64-apple-darwin.tar.gz"
      sha256 "b9688520c06c331fb3f0c220001b6ce524ab277f4d4fdc59facedf868772a651"
    end
    on_intel do
      url "https://github.com/abdelrahmanwesamgad/agentaudit/releases/download/v0.1.28/agentaudit-x86_64-apple-darwin.tar.gz"
      sha256 "32c84ff2b4488d6b6422899b7feb1f36293c3d038505e5b7942e35cd59583b40"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/abdelrahmanwesamgad/agentaudit/releases/download/v0.1.28/agentaudit-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c9b66287ae525aa2960d240825a8edbbcac486db86eedb51385148594d0ac288"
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
