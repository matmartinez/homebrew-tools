class Blocksay < Formula
  desc "Render text as blocky ASCII art"
  homepage "https://github.com/matmartinez/blocksay"
  url "https://github.com/matmartinez/blocksay/archive/refs/tags/v0.1.2.tar.gz"
  sha256 "14cc3dc190209d1ecd6975b3213bf3d1e33a96b0f6e5ad4a10a631b1f608a1b5"
  license "MIT"

  bottle do
    root_url "https://ghcr.io/v2/matmartinez/tools"
    manifest_sha256 "4cede2d8ab9eb31bde4fee631113e5a98f7e9571a68c4598e182de6d5fc449aa"
    sha256 cellar: :any_skip_relocation, arm64_tahoe: "7109c4cdf69c6fa3695b4d8bff5b1b7087066f9901d494882372c7deda74154a"
  end

  on_linux do
    depends_on "swift" => :build
  end

  def install
    system "swift", "build", "-c", "release", "--disable-sandbox"
    bin.install ".build/release/blocksay"
  end

  test do
    output = shell_output("#{bin}/blocksay a")
    assert_equal 4, output.lines.count
  end
end
