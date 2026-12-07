# Formula for the ermoluk/homebrew-tap tap (`brew install ermoluk/tap/mcp-warden`).
# Rendered by packaging/render.sh from the release's SHA256SUMS and pushed to
# the tap by the release workflow. Installs the prebuilt release binary.
class McpWarden < Formula
  desc "Local-first credential broker MCP server for AI coding agents"
  homepage "https://github.com/ermoluk/mcp-warden"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/ermoluk/mcp-warden/releases/download/v0.6.2/mcp-warden-aarch64-apple-darwin.tar.gz"
      sha256 "cc1efd2ff93898f47f473525bcd4e23f03a7b9f3543d5e9ae8023ef254dc620c"
    end
    on_intel do
      url "https://github.com/ermoluk/mcp-warden/releases/download/v0.6.2/mcp-warden-x86_64-apple-darwin.tar.gz"
      sha256 "e9044616d756403c75cabb3dbc0434bcab65884bf9c61b310946a9bf4a4bcd2d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ermoluk/mcp-warden/releases/download/v0.6.2/mcp-warden-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f2055c4c2ee8957a517813625085639c3d2a5d36267464b87701d3e8e5f8ff5d"
    end
    on_intel do
      url "https://github.com/ermoluk/mcp-warden/releases/download/v0.6.2/mcp-warden-x86_64-unknown-linux-musl.tar.gz"
      sha256 "fbcaeff2d1a90eabc30c7b717c3b6ca4a9504f9e77a86f33edbd431e8c939afb"
    end
  end

  def install
    bin.install "mcp-warden"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mcp-warden --version")
  end
end
