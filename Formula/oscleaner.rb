class Oscleaner < Formula
  desc "Cross-platform system cleanup CLI to free up disk space"
  homepage "https://github.com/hebertcisco/oscleaner"
  url "https://github.com/hebertcisco/oscleaner/archive/refs/tags/v1.2.2.tar.gz"
  version "1.2.2"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args(path: ".")
  end

  test do
    assert_match "Scan, preview, and clean", shell_output("#{bin}/oscleaner --help")
    assert_match "list", shell_output("#{bin}/oscleaner --help")
  end
end
