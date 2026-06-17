class Flowwyyy < Formula
  desc "Task and memory layer for Claude Code and Codex (flow, with batteries)"
  homepage "https://github.com/vishnukv-facets/flowwyyy"
  version "0.1.0-alpha.2"
  license "MIT"
  depends_on :macos

  if Hardware::CPU.arm?
    url "https://github.com/vishnukv-facets/flowwyyy/releases/download/v0.1.0-alpha.2/flow-darwin-arm64.tar.gz"
    sha256 "d61d868c52beb2142aa5adfdfe97964e9d08383192b7b9e99a6e5318ad96a618"
  else
    url "https://github.com/vishnukv-facets/flowwyyy/releases/download/v0.1.0-alpha.2/flow-darwin-amd64.tar.gz"
    sha256 "12e49dbeeca8b33ed428a1b6353d160c022ebc160aad8546371ee5a9e08a76bf"
  end

  def install
    bin.install "flow"
  end

  test do
    assert_match "0.1.0-alpha.2", shell_output("#{bin}/flow --version")
  end
end
