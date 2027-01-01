class Router < Formula
  desc "Picks an AI model for a job by size and plan usage"
  homepage "https://github.com/Cy130rg/router"
  # The sums are the ones in the release's signed SHA256SUMS. This one is the Mac's; Linux has its own below.
  url "https://github.com/Cy130rg/router/releases/download/v0.1.0/router-v0.1.0-darwin-arm64.tar.gz"
  sha256 "a5aa18a28c8b60fd1bb7a6760ab30507bb0748ad233654c129d49a4a47460f5f"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64 # on an Intel Mac: build it from the source
  end

  on_linux do
    on_arm do
      url "https://github.com/Cy130rg/router/releases/download/v0.1.0/router-v0.1.0-linux-arm64.tar.gz"
      sha256 "5ecb852a955689202b45e0651546da0f2631a0ca061b51a6fb67e82067f84c4e"
    end
    on_intel do
      url "https://github.com/Cy130rg/router/releases/download/v0.1.0/router-v0.1.0-linux-amd64.tar.gz"
      sha256 "c4f574528a4dd44d6f44a313f16288ef7c1201ddde1250114d65431c50628c39"
    end
  end

  def install
    bin.install "router"
    prefix.install "THIRD_PARTY_LICENSES" # Homebrew takes LICENSE and NOTICE by itself, not this one
    pkgshare.install "docs"
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/router version")
  end
end
