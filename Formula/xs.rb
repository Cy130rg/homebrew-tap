class Xs < Formula
  desc "Searchable, self-compressing archive of your AI coding sessions"
  homepage "https://github.com/Cy130rg/xs"
  # The sums are the ones in the release's signed SHA256SUMS. This one is the Mac's; Linux has its own below.
  url "https://github.com/Cy130rg/xs/releases/download/v0.2.0/xs-v0.2.0-darwin-arm64.tar.gz"
  sha256 "cbad5c305306569bbcf9da6774b0cc51522292d98e34256878d3a53d76c2cd19"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64 # on an Intel Mac: build it from the source
  end

  on_linux do
    on_arm do
      url "https://github.com/Cy130rg/xs/releases/download/v0.2.0/xs-v0.2.0-linux-arm64.tar.gz"
      sha256 "cd57477ac837f5088c82fed0909255a43551e257f5139811bb352287ad8ef8bd"
    end
    on_intel do
      url "https://github.com/Cy130rg/xs/releases/download/v0.2.0/xs-v0.2.0-linux-amd64.tar.gz"
      sha256 "37550b02466fd69feb1ed32f303113419c2d1dc4d18479f8d8fd58698620100a"
    end
  end

  def install
    bin.install "xs"
    prefix.install "THIRD_PARTY_LICENSES" # Homebrew takes LICENSE and NOTICE by itself, not this one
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
