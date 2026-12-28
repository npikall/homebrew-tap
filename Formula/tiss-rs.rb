class TissRs < Formula
  desc "Track TU Wien courses, exam dates and registration deadlines"
  homepage "https://github.com/npikall/tiss-rs"
  # No releases yet — pinned to a development commit. Run the update workflow after first release.
  url "https://github.com/npikall/tiss-rs/archive/e628a0f21139c955837f7d8a408036ed5ab9cf0d.tar.gz"
  version "0.0.0-dev"
  sha256 "e68f820bf6cdb4ad1d40a7282bf70910b1c3506e0d3352ce9f21149cd0c6d2ce"
  license "MIT"

  depends_on "rust" => :build

  conflicts_with "tiss-cli", because: "both install a `tiss` binary"

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "TU Wien", shell_output("#{bin}/tiss --help")
  end
end
