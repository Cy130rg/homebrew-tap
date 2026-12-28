class Sudoify < Formula
  desc "Run your AI's list of commands yourself, each with its reason"
  homepage "https://github.com/Cy130rg/sudoify"
  license "Apache-2.0"

  depends_on :linux # never tried on a Mac

  # The sums are the ones in the release's signed SHA256SUMS.
  if Hardware::CPU.arm?
    url "https://github.com/Cy130rg/sudoify/releases/download/v0.1.0/sudoify-v0.1.0-linux-arm64.tar.gz"
    sha256 "a4653685845c7b4489f3d2478c7fc55828e65010854c7a574523193a43374cb2"
  else
    url "https://github.com/Cy130rg/sudoify/releases/download/v0.1.0/sudoify-v0.1.0-linux-amd64.tar.gz"
    sha256 "b84421f86013a2cbe65f0b5692a40faabb474b12b89fc17c67f124e9922322d1"
  end

  def install
    bin.install "sudoify"
    pkgshare.install "docs"
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/sudoify --version 2>&1")
  end
end
