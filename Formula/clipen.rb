class Clipen < Formula
  desc "Zero-dependency pure-Rust headless 2D / SVG / .ai / PNG-trace vector CAD & illustration engine"
  homepage "https://github.com/wrong-nebula/clipen"
  url "https://github.com/wrong-nebula/clipen/archive/refs/tags/v0.6.0.tar.gz"
  sha256 "76bfb97211ff44fa15eadccc1349e082e9727cafcc0c65d3cabf99700750b728"
  license any_of: ["MIT", "Apache-2.0"]
  head "https://github.com/wrong-nebula/clipen.git", branch: "main"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args(path: "crates/clipen-cli")
  end

  test do
    assert_match "clipen", shell_output("#{bin}/clipen --version")
    out = shell_output("#{bin}/clipen eval --strict -e 'a = slot((10, 20), (60, 20), 14) | fill(\"#38bdf8\");'")
    assert_match "SI=0", out
  end
end
