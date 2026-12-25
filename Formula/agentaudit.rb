class Agentaudit < Formula
  desc "Check a repo for hidden auto-run tasks, hooks and risky agent settings"
  homepage "https://github.com/abdelrahmanwesamgad/agentaudit"
  version "0.1.30"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/abdelrahmanwesamgad/agentaudit/releases/download/v0.1.30/agentaudit-aarch64-apple-darwin.tar.gz"
      sha256 "8d56447fc78a9c1adf73f6f8960a2623100a36f53e44b549e9277daa909ed37b"
    end
    on_intel do
      url "https://github.com/abdelrahmanwesamgad/agentaudit/releases/download/v0.1.30/agentaudit-x86_64-apple-darwin.tar.gz"
      sha256 "26f68c3bde3eb4736baaeafd83630f7f2b5d0fe0a15d96b881bb06d2e57df27e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/abdelrahmanwesamgad/agentaudit/releases/download/v0.1.30/agentaudit-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c1585a52fd38372d538ad18d8ec4b73a1fd5a5febd45002c42b31a52747dd21f"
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
