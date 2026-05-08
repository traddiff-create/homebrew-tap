class Clawd < Formula
  desc "StoneD CLI — scaffold and manage file-defined personal AI workspaces"
  homepage "https://github.com/traddiff-create/stoned-os"
  url "https://github.com/traddiff-create/stoned-os/archive/refs/tags/v0.4.0.tar.gz"
  sha256 "6ee0fe0619cf263295cd23998d385cb4e2c92601375e32a09d6eee76ecbe34d4"
  license "MIT"
  version "0.4.0"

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
