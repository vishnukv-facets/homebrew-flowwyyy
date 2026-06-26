class Flowwyyy < Formula
  desc "Task and memory layer for Claude Code and Codex (flow, with batteries)"
  homepage "https://github.com/vishnukv-facets/flowwyyy"
  version "0.1.0-alpha.4"
  license "MIT"
  depends_on :macos

  if Hardware::CPU.arm?
    url "https://github.com/vishnukv-facets/flowwyyy/releases/download/v0.1.0-alpha.4/flow-darwin-arm64.tar.gz"
    sha256 "cd9063e893f896025bb8df4a3418830aebc43ae3d1d29359293e1fbaf464466a"
  else
    url "https://github.com/vishnukv-facets/flowwyyy/releases/download/v0.1.0-alpha.4/flow-darwin-amd64.tar.gz"
    sha256 "064cda2948e9afcb540696fb1c1f68038f5fa8719f1b648386408f5b9dcf5b77"
  end

  def install
    bin.install "flow"
  end

  test do
    assert_match "0.1.0-alpha.4", shell_output("#{bin}/flow --version")
  end
end
