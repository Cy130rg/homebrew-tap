class Sudoify < Formula
  desc "Run your AI's list of commands yourself, each with its reason"
  homepage "https://github.com/Cy130rg/sudoify"
  # The sums are the ones in the release's signed SHA256SUMS. This one is the Mac's; Linux has its own below.
  url "https://github.com/Cy130rg/sudoify/releases/download/v0.3.0/sudoify-v0.3.0-darwin-arm64.tar.gz"
  sha256 "9b5d09c2c76689f22937fd559f3d259073d0f86408f54434b0c241fbd22f0d13"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64 # on an Intel Mac: build it from the source
  end

  on_linux do
    on_arm do
      url "https://github.com/Cy130rg/sudoify/releases/download/v0.3.0/sudoify-v0.3.0-linux-arm64.tar.gz"
      sha256 "beb19c09c2a7957e768b278bed1ce8cd42b45713266b3e97015a9e17a0587a2b"
    end
    on_intel do
      url "https://github.com/Cy130rg/sudoify/releases/download/v0.3.0/sudoify-v0.3.0-linux-amd64.tar.gz"
      sha256 "bc41d7966579471b0ac6c89d10a0ff98532afd42cdf770f7e4ef4b115608de8b"
    end
  end

  def install
    bin.install "sudoify"
    prefix.install "THIRD_PARTY_LICENSES" # Homebrew takes LICENSE and NOTICE by itself, not this one
    pkgshare.install "docs"
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/sudoify --version 2>&1")
  end
end
