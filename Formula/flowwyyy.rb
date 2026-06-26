class Flowwyyy < Formula
  desc "Task and memory layer for Claude Code and Codex (flow, with batteries)"
  homepage "https://github.com/vishnukv-facets/flowwyyy"
  version "0.1.0-alpha.5"
  license "MIT"
  depends_on :macos

  if Hardware::CPU.arm?
    url "https://github.com/vishnukv-facets/flowwyyy/releases/download/v0.1.0-alpha.5/flow-darwin-arm64.tar.gz"
    sha256 "816f9181e2aa6adc5156ff9adce01576dd63ccdd4a4e17c38957e77aef08ef8a"
  else
    url "https://github.com/vishnukv-facets/flowwyyy/releases/download/v0.1.0-alpha.5/flow-darwin-amd64.tar.gz"
    sha256 "2f4bf8dd8cb534a0da7644d6bea725b0442576741630681e8ae851593b2ab3d3"
  end

  def install
    bin.install "flow"
  end

  test do
    assert_match "0.1.0-alpha.5", shell_output("#{bin}/flow --version")
  end
end
