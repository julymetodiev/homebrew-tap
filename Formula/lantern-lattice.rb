class LanternLattice < Formula
  desc "The call graph from your compiler or type checker, for humans and coding agents"
  homepage "https://github.com/julymetodiev/lantern-lattice"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/julymetodiev/lantern-lattice/releases/download/v0.6.4/latt-v0.6.4-aarch64-apple-darwin.tar.gz"
      sha256 "09180b5b49a9d5cb2fbbeb42f09becc75daa12027d30d14c73f027fa07a03b86"
    end
    on_intel do
      url "https://github.com/julymetodiev/lantern-lattice/releases/download/v0.6.4/latt-v0.6.4-x86_64-apple-darwin.tar.gz"
      sha256 "2d8ac01fe9c298c0c8f561b6f5618a98988ab1c7cbf2ea086c208a844f1e51b2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/julymetodiev/lantern-lattice/releases/download/v0.6.4/latt-v0.6.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "409835aa7f5d5be5755938128be7175f17e5793ffd33e8265766968d4c622a5b"
    end
    on_intel do
      url "https://github.com/julymetodiev/lantern-lattice/releases/download/v0.6.4/latt-v0.6.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "353a7029486e1c0e94becc38a16fa30c1f8445206d0300e39ce375240187c30c"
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
