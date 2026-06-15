# Homebrew formula for flowwyyy — flow, with batteries.
# The installed command is `flow`; the formula is named `flowwyyy` to avoid
# colliding with homebrew-core's `flow`.
class Flowwyyy < Formula
  desc "flow, with batteries — task & memory layer for Claude Code and Codex"
  homepage "https://github.com/vishnukv-facets/flowwyyy"
  version "0.1.0-alpha.1"
  license "MIT"
  depends_on :macos

  on_arm do
    url "https://github.com/vishnukv-facets/flowwyyy/releases/download/v0.1.0-alpha.1/flow-darwin-arm64.tar.gz"
    sha256 "908b764026738106a203a47921a9639439d010a77bfa69d333097ce7f4f5d87d"
  end

  on_intel do
    url "https://github.com/vishnukv-facets/flowwyyy/releases/download/v0.1.0-alpha.1/flow-darwin-amd64.tar.gz"
    sha256 "5d41f3b468f6f188e9dffaf139b9a22745c423589f782df7f45237eaf47e189f"
  end

  def install
    bin.install "flow"
  end

  test do
    assert_match "0.1.0-alpha.1", shell_output("#{bin}/flow --version")
  end
end
