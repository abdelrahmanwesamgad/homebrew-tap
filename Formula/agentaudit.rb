class Agentaudit < Formula
  desc "Check a repo for hidden auto-run tasks, hooks and risky agent settings"
  homepage "https://github.com/abdelrahmanwesamgad/agentaudit"
  version "0.1.25"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/abdelrahmanwesamgad/agentaudit/releases/download/v0.1.25/agentaudit-aarch64-apple-darwin.tar.gz"
      sha256 "4d546e96a4730df58a5eeeef32b803cea53afca40e336e9724900304a908d5bb"
    end
    on_intel do
      url "https://github.com/abdelrahmanwesamgad/agentaudit/releases/download/v0.1.25/agentaudit-x86_64-apple-darwin.tar.gz"
      sha256 "9ae9fb965ced9a4d372a4a133989925780b41f96b909ee4e06576cd2d9e4861b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/abdelrahmanwesamgad/agentaudit/releases/download/v0.1.25/agentaudit-x86_64-unknown-linux-musl.tar.gz"
      sha256 "370853a58a4f2b47f720ed1da5ea968172e45cf44e7a7cb62049cebc93fcfd91"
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
