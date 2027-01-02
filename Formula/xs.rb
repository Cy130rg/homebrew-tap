class Xs < Formula
  desc "Searchable, self-compressing archive of your AI coding sessions"
  homepage "https://github.com/Cy130rg/xs"
  # The sums are the ones in the release's signed SHA256SUMS. This one is the Mac's; Linux has its own below.
  url "https://github.com/Cy130rg/xs/releases/download/v0.3.0/xs-v0.3.0-darwin-arm64.tar.gz"
  sha256 "c17110a5722f6b3489496058b8d6e77c3ca5c4ee0c8bf9ecf9da1d0adf5d87b6"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64 # on an Intel Mac: build it from the source
  end

  on_linux do
    on_arm do
      url "https://github.com/Cy130rg/xs/releases/download/v0.3.0/xs-v0.3.0-linux-arm64.tar.gz"
      sha256 "6189b89fb937a5026da5ec7bc0839bf8bf01687382d8a64bab9b898940c14f0f"
    end
    on_intel do
      url "https://github.com/Cy130rg/xs/releases/download/v0.3.0/xs-v0.3.0-linux-amd64.tar.gz"
      sha256 "8acb773bd997337a6cebc057ee052585dea618136a355bd4a305f2b3e83ac730"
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
