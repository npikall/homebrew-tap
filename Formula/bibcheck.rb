class Bibcheck < Formula
  desc "CLI to check the validity of bib files"
  homepage "https://github.com/npikall/bibcheck"
  # No releases yet — pinned to a development commit. Run the update workflow after first release.
  url "https://github.com/npikall/bibcheck/archive/942d15078e087256b7ce8b08595eaf2085cf2fe3.tar.gz"
  version "0.0.0-dev"
  sha256 "459eca6fd249b08962f60e932f8397cb00cf6cffd1dfdb4c858c2a70be661ce7"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args
  end

  test do
    assert_path_exists bin/"bibcheck"
  end
end
