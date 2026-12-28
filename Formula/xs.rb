class Xs < Formula
  desc "Searchable, self-compressing archive of your AI coding sessions"
  homepage "https://github.com/Cy130rg/xs"
  license "Apache-2.0"

  depends_on :linux # the Mac version isn't released yet

  # The sums are the ones in the release's signed SHA256SUMS.
  if Hardware::CPU.arm?
    url "https://github.com/Cy130rg/xs/releases/download/v0.1.2/xs-v0.1.2-linux-arm64.tar.gz"
    sha256 "401f72320a05170fc72b700f2fe550dc40f307d4f2e9bf13d635c39524e160b5"
  else
    url "https://github.com/Cy130rg/xs/releases/download/v0.1.2/xs-v0.1.2-linux-amd64.tar.gz"
    sha256 "601cc5f72770421c99e3468419621c970c6f5d0a9713087ced2174d15ca1a185"
  end

  def install
    bin.install "xs"
    # xs looks for its guide for the AI in share/xs/docs beside the program.
    pkgshare.install "docs"
  end

  def caveats
    <<~EOS
      Run this once; it asks before it changes anything:
        xs setup
    EOS
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/xs version 2>&1")
  end
end
