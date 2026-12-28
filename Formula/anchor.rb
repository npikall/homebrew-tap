class Anchor < Formula
  desc "Pin GitHub Action Jobs"
  homepage "https://github.com/npikall/anchor"
  # No releases yet — pinned to a development commit. Run the update workflow after first release.
  url "https://github.com/npikall/anchor/archive/f354ca2b0122e052ef204ca817e00ac020de674a.tar.gz"
  version "0.0.0-dev"
  sha256 "b386da4fa4ae6814471f722c4bdf07384be9056261fe733389cef1e36588e518"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args
  end

  test do
    assert_path_exists bin/"anchor"
  end
end
