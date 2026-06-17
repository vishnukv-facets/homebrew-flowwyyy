class Flowwyyy < Formula
  desc "Task and memory layer for Claude Code and Codex (flow, with batteries)"
  homepage "https://github.com/vishnukv-facets/flowwyyy"
  version "0.1.0-alpha.2"
  license "MIT"
  depends_on :macos

  if Hardware::CPU.arm?
    url "https://github.com/vishnukv-facets/flowwyyy/releases/download/v0.1.0-alpha.2/flow-darwin-arm64.tar.gz"
    sha256 "fa295f3c80f15108a4d22831da1aba2abc8220544702dd2dbcdd771982d4d293"
  else
    url "https://github.com/vishnukv-facets/flowwyyy/releases/download/v0.1.0-alpha.2/flow-darwin-amd64.tar.gz"
    sha256 "df6bbea48269d9343ba1b974ca0dfad34a8e5a5b1c2387a4826ff0a64c61dee9"
  end

  def install
    bin.install "flow"
  end

  test do
    assert_match "0.1.0-alpha.2", shell_output("#{bin}/flow --version")
  end
end
