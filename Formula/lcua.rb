class Lcua < Formula
  desc "macOS GUI automation CLI with a background approval helper"
  homepage "https://github.com/moeki0/lite-cua"
  version "0.1.0"
  license "MIT"

  depends_on :macos
  depends_on arch: :arm64

  url "https://github.com/moeki0/lite-cua/releases/download/v0.1.0/lite-cua-arm64.tar.gz"
  sha256 "2abbaa49db9c270565966b57f71135aad4b47467f3a5f8debc154d6153707184"

  def install
    bin.install "lcua"
    bin.install "LiteCua"
    (share/"lite-cua").install "skills"
  end

  def caveats
    <<~EOS
      To install the Claude Code skill so agents pick up lcua-specific guidance:

        mkdir -p ~/.claude/skills/lcua
        cp #{share}/lite-cua/skills/lcua/SKILL.md ~/.claude/skills/lcua/

      Start the approval helper before running destructive lcua commands:

        lcua daemon start

      LiteCua needs macOS Accessibility and Screen Recording permissions on
      first use.
    EOS
  end

  test do
    assert_match "usage: lcua", shell_output("#{bin}/lcua --help 2>&1", 2)
  end
end
