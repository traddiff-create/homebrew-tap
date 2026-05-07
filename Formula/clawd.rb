class Clawd < Formula
  desc "StoneD CLI — scaffold and manage file-defined personal AI workspaces"
  homepage "https://github.com/traddiff-create/stoned-os"
  url "https://github.com/traddiff-create/stoned-os/archive/refs/tags/v0.3.0.tar.gz"
  sha256 "b90dacd9980c39db4c8cbe57179599483029043166c46d6ea32286cc4dc02c36"
  license "MIT"
  version "0.3.0"

  depends_on "node@22"

  def install
    libexec.install Dir["*"]
    (bin/"clawd").write <<~SH
      #!/bin/bash
      exec "#{Formula["node@22"].opt_bin}/node" "#{libexec}/cli/bin/clawd.mjs" "$@"
    SH
    chmod 0755, bin/"clawd"
  end

  test do
    assert_match "clawd", shell_output("#{bin}/clawd --help")
  end
end
