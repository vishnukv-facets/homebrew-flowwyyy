class Flowwyyy < Formula
  desc "Task and memory layer for Claude Code and Codex (flow, with batteries)"
  homepage "https://github.com/vishnukv-facets/flowwyyy"
  version "0.1.0-alpha.3"
  license "MIT"
  depends_on :macos

  if Hardware::CPU.arm?
    url "https://github.com/vishnukv-facets/flowwyyy/releases/download/v0.1.0-alpha.3/flow-darwin-arm64.tar.gz"
    sha256 "5f16dbce668518c25329ecb1f319987ce58dfa5120b2447d4f1f624370aeb101"
  else
    url "https://github.com/vishnukv-facets/flowwyyy/releases/download/v0.1.0-alpha.3/flow-darwin-amd64.tar.gz"
    sha256 "1b928baca85de2c7d6d3d563748328b59bec8b6bd277c5c2406899317572481e"
  end

  def install
    bin.install "flow"
  end

  test do
    assert_match "0.1.0-alpha.3", shell_output("#{bin}/flow --version")
  end
end
