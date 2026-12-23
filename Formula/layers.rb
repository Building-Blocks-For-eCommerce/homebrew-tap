class Layers < Formula
  desc "Build, test and deploy Layers Functions"
  homepage "https://github.com/Building-Blocks-For-eCommerce/layers-cli"
  url "https://github.com/Building-Blocks-For-eCommerce/layers-cli/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "55a83a41c62f49289d23fd66d026f04947f6cc8f31ed36393a2238020bcb7b11"
  license "MIT"

  depends_on "go" => :build
  depends_on "node"

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w -X main.version=v#{version}")
    generate_completions_from_executable(bin/"layers", "completion")
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/layers --version")
    system bin/"layers", "init", "example"
    assert_path_exists testpath/"example/extensions/title/index.ts"
  end
end
