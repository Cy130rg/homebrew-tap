class Router < Formula
  desc "Picks an AI model for a job by size and plan usage"
  homepage "https://github.com/Cy130rg/router"
  # The sums are the ones in the release's signed SHA256SUMS. This one is the Mac's; Linux has its own below.
  url "https://github.com/Cy130rg/router/releases/download/v0.2.0/router-v0.2.0-darwin-arm64.tar.gz"
  sha256 "5036233c903a8b4077d8f611b6fb8ff5b42eeef7b1cd33c30f5fa48f7648ad9f"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64 # on an Intel Mac: build it from the source
  end

  on_linux do
    on_arm do
      url "https://github.com/Cy130rg/router/releases/download/v0.2.0/router-v0.2.0-linux-arm64.tar.gz"
      sha256 "ccdaa2d5fc5a7e7a89b61f5aaae57f8ba96cb519a428afa7d5120439283a112e"
    end
    on_intel do
      url "https://github.com/Cy130rg/router/releases/download/v0.2.0/router-v0.2.0-linux-amd64.tar.gz"
      sha256 "5c774390188568858f1af887a263268725a472557eb570ae5538f28ef8c4538c"
    end
  end

  def install
    bin.install "router"
    prefix.install "THIRD_PARTY_LICENSES" # Homebrew takes LICENSE and NOTICE by itself, not this one
    pkgshare.install "docs"
  end

  def caveats
    <<~EOS
      Now type: router setup
    EOS
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/router version")
  end
end
