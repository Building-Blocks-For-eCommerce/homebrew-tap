class Layers < Formula
  desc "Build, test and deploy Layers Functions"
  homepage "https://github.com/Building-Blocks-For-eCommerce/layers-cli"
  url "https://github.com/Building-Blocks-For-eCommerce/layers-cli/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "9b429beeee48c3f6f353ba545ea48a1069ea661f696f7761128524fdd9a0d496"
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
