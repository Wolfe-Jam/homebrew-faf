class RustFafMcp < Formula
  desc "Rust MCP server for FAF — 11 tools, IANA-registered format"
  homepage "https://faf.one"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Wolfe-Jam/rust-faf-mcp/releases/download/v0.9.2/rust-faf-mcp-0.9.2-aarch64-apple-darwin.tar.gz"
      sha256 "0ef51e49a381ba6b726fcc6c51a8f55dd32a231f301da6a6ce613c17ff84f461"
    end

    on_intel do
      url "https://github.com/Wolfe-Jam/rust-faf-mcp/releases/download/v0.9.2/rust-faf-mcp-0.9.2-x86_64-apple-darwin.tar.gz"
      sha256 "d5a7d8174412be84401f4da84ce4d40e1b9cea90bb7ff22984a996224426a6e6"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Wolfe-Jam/rust-faf-mcp/releases/download/v0.9.2/rust-faf-mcp-0.9.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "211c889ee5c1f45361584627ecca2a0f563933947997b1cc743ae2ac36e1f8fa"
    end
  end

  def install
    bin.install "rust-faf-mcp"
  end

  test do
    assert_match "rust-faf-mcp #{version}", shell_output("#{bin}/rust-faf-mcp --version")
  end
end
