class LanternLattice < Formula
  desc "The call graph from your compiler or type checker, for humans and coding agents"
  homepage "https://github.com/julymetodiev/lantern-lattice"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/julymetodiev/lantern-lattice/releases/download/v0.6.3/latt-v0.6.3-aarch64-apple-darwin.tar.gz"
      sha256 "2a4cfe651e49c0736565be6b738940152ab926b7f0eaad3c9d4af0a7c87d7604"
    end
    on_intel do
      url "https://github.com/julymetodiev/lantern-lattice/releases/download/v0.6.3/latt-v0.6.3-x86_64-apple-darwin.tar.gz"
      sha256 "5f06fb0a01c3a2d95658147c17b655723bd11c803f7fbeeb16cc4d765b3d892d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/julymetodiev/lantern-lattice/releases/download/v0.6.3/latt-v0.6.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "818a56f4cb27b825410c9ed8479877c69c55f9210af2cad7fb308a2620eee05f"
    end
    on_intel do
      url "https://github.com/julymetodiev/lantern-lattice/releases/download/v0.6.3/latt-v0.6.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2351cb93c725ba2d41c18686727fe34b19b94ae32993167cd24f17a3ad868237"
    end
  end

  def install
    bin.install "latt"
  end

  def caveats
    <<~EOS
      For exact answers, Lantern Lattice needs rust-analyzer for Rust, tsrs for TypeScript and JavaScript,
      pyrefly for Python, go with scip-go and gopls for Go, and clangd with clangd-indexer for
      C and C++, from https://github.com/clangd/clangd/releases:
        rustup component add rust-analyzer rust-src
        npm install -g tsrs
        pipx install pyrefly
        go install github.com/scip-code/scip-go/cmd/scip-go@latest
        go install golang.org/x/tools/gopls@latest

      In Claude Code:
        /plugin marketplace add julymetodiev/lantern-lattice
        /plugin install latt@latt

      For other agents, and to see the graph with `latt view`:
        https://github.com/julymetodiev/lantern-lattice
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/latt --version")
  end
end
