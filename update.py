#!/usr/bin/env python3
"""Writes Formula/*.rb from the latest release of each tool. Checksums are the ones published with the release."""
import json
import os
import urllib.request

OWNER = "abdelrahmanwesamgad"
TOOLS = {
    "agent-undo": "Snapshot and restore your project folder around AI coding agents",
    "agentaudit": "Check a repo for hidden auto-run tasks, hooks and risky agent settings",
    "is-claude-nerfed": "Compare your last week of Claude Code sessions with the month before",
    "postscan": "Find dangerous npm install scripts before you approve them",
    "scrubrun": "Keep your API keys out of your AI agent's chat",
}
TARGETS = ["aarch64-apple-darwin", "x86_64-apple-darwin", "x86_64-unknown-linux-musl"]


def get(url):
    req = urllib.request.Request(url)
    if url.startswith("https://api.github.com/") and os.environ.get("GH_TOKEN"):
        req.add_header("Authorization", "Bearer " + os.environ["GH_TOKEN"])
    return urllib.request.urlopen(req, timeout=30).read().decode()


for tool, desc in TOOLS.items():
    tag = json.loads(get(f"https://api.github.com/repos/{OWNER}/{tool}/releases/latest"))["tag_name"]
    base = f"https://github.com/{OWNER}/{tool}/releases/download/{tag}/{tool}"
    url = {t: f"{base}-{t}.tar.gz" for t in TARGETS}
    sha = {t: get(url[t] + ".sha256").split()[0] for t in TARGETS}
    # Releases before the Commons Clause change stay plain MIT; read the tag's own LICENSE.
    lic_text = get(f"https://raw.githubusercontent.com/{OWNER}/{tool}/{tag}/LICENSE")
    license_line = "license :cannot_represent" if "Commons Clause" in lic_text else 'license "MIT"'
    assert all(len(s) == 64 and int(s, 16) >= 0 for s in sha.values()), sha
    arm, intel, linux = TARGETS
    cls = "".join(p.capitalize() for p in tool.split("-"))
    with open(f"Formula/{tool}.rb", "w") as f:
        f.write(f'''class {cls} < Formula
  desc "{desc}"
  homepage "https://github.com/{OWNER}/{tool}"
  version "{tag.removeprefix("v")}"
  {license_line}

  on_macos do
    on_arm do
      url "{url[arm]}"
      sha256 "{sha[arm]}"
    end
    on_intel do
      url "{url[intel]}"
      sha256 "{sha[intel]}"
    end
  end

  on_linux do
    on_intel do
      url "{url[linux]}"
      sha256 "{sha[linux]}"
    end
    depends_on arch: :x86_64
  end

  def install
    bin.install "{tool}"
  end

  test do
    assert_match version.to_s, shell_output("#{{bin}}/{tool} --version")
  end
end
''')
    print(tool, tag)
