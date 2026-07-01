class Flowwyyy < Formula
  desc "Task and memory layer for Claude Code and Codex (flow, with batteries)"
  homepage "https://github.com/vishnukv-facets/flowwyyy"
  version "0.1.0-alpha.6"
  license "MIT"
  depends_on :macos

  if Hardware::CPU.arm?
    url "https://github.com/vishnukv-facets/flowwyyy/releases/download/v0.1.0-alpha.6/flow-darwin-arm64.tar.gz"
    sha256 "ae31cc8cec7781c0fdf2b2df66e97842934cfd2528641f2ef8bc2a868391a2c3"
  else
    url "https://github.com/vishnukv-facets/flowwyyy/releases/download/v0.1.0-alpha.6/flow-darwin-amd64.tar.gz"
    sha256 "59d2e249f7b5c421a2b30e6df140d65326339b0bab8e2ef31d2b0bacb62d2caa"
  end

  def install
    bin.install "flow"
  end

  test do
    assert_match "0.1.0-alpha.6", shell_output("#{bin}/flow --version")
  end
end
