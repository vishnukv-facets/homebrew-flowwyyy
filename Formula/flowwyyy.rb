class Flowwyyy < Formula
  desc "Task and memory layer for Claude Code and Codex (flow, with batteries)"
  homepage "https://github.com/vishnukv-facets/flowwyyy"
  version "0.1.0-alpha.7"
  license "MIT"
  depends_on :macos

  if Hardware::CPU.arm?
    url "https://github.com/vishnukv-facets/flowwyyy/releases/download/v0.1.0-alpha.7/flow-darwin-arm64.tar.gz"
    sha256 "e514e8d3cda42e5e045069652b44d84f401056b7cb43438fb4344556280a7eb3"
  else
    url "https://github.com/vishnukv-facets/flowwyyy/releases/download/v0.1.0-alpha.7/flow-darwin-amd64.tar.gz"
    sha256 "62c5969a199742276f49c1c2cc6e3439f9c444a1856e9e03b30c866c83c8b471"
  end

  def install
    bin.install "flow"
  end

  test do
    assert_match "0.1.0-alpha.7", shell_output("#{bin}/flow --version")
  end
end
