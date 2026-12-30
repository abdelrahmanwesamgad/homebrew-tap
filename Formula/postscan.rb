class Postscan < Formula
  desc "Find dangerous npm install scripts before you approve them"
  homepage "https://github.com/abdelrahmanwesamgad/postscan"
  version "0.1.28"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/abdelrahmanwesamgad/postscan/releases/download/v0.1.28/postscan-aarch64-apple-darwin.tar.gz"
      sha256 "ccef1cc935e1e5209ed1825eb3a95d2975a3ceffc25087e9f60c85fff76ec02b"
    end
    on_intel do
      url "https://github.com/abdelrahmanwesamgad/postscan/releases/download/v0.1.28/postscan-x86_64-apple-darwin.tar.gz"
      sha256 "baa5fe95e1397d486d19a7e47532cb1fcfa8c71f2fd2df3a8ced8bdd1c69fa65"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/abdelrahmanwesamgad/postscan/releases/download/v0.1.28/postscan-x86_64-unknown-linux-musl.tar.gz"
      sha256 "60af011e4b016a68a0e9b66b5b460a1a4fcb6f0a6057f8b7055c9a3b4c9d9d94"
    end
    depends_on arch: :x86_64
  end

  def install
    bin.install "postscan"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/postscan --version")
  end
end
