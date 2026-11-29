class PostCortex < Formula
  desc "MCP server that gives AI assistants long-term, searchable memory"
  homepage "https://github.com/julymetodiev/post-cortex"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/julymetodiev/post-cortex/releases/download/v0.7.12/pcx-x86_64-apple-darwin"
      sha256 "ba1b93177a7b156b0b52f668337eba72d3793b3577dbdd02186e922bbeba6746"
    else
      url "https://github.com/julymetodiev/post-cortex/releases/download/v0.7.12/pcx-aarch64-apple-darwin"
      sha256 "b208574a282adcea1b41ae40e9006efc7441835641eb164be938f9330b61f91c"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/julymetodiev/post-cortex/releases/download/v0.7.12/pcx-x86_64-unknown-linux-gnu"
      sha256 "8c03f8ad755f347dda0cb5950e18aa30ba46269dc41d6bd3b5b43713b00f93d2"
    end
  end

  def install
    # Install post-cortex (stdio MCP server)
    if OS.mac? && Hardware::CPU.intel?
      bin.install "pcx-x86_64-apple-darwin" => "pcx"
    elsif OS.mac? && Hardware::CPU.arm?
      bin.install "pcx-aarch64-apple-darwin" => "pcx"
    elsif OS.linux?
      bin.install "pcx-x86_64-unknown-linux-gnu" => "pcx"
    end
  end

  def caveats
    <<~EOS
      Post-Cortex (pcx) is installed.

      1. Start the daemon:      pcx start
      2. Check it:              pcx status
      3. Point your agent at it:
         Claude Code: set the post-cortex plugin's url to http://127.0.0.1:3737
         Other agents: pcx setup --self-hosted

      Data: ~/.post-cortex/data · MCP: http://127.0.0.1:3737/mcp
      Docs: https://docs.pcx.is/daemon/install/
    EOS
  end

  test do
    # Test stdio server
    assert_path_exists bin/"pcx"

    # Test daemon help output
    output = shell_output("#{bin}/pcx help 2>&1")
    assert_match "Post-Cortex", output
  end
end
