class Xs < Formula
  desc "Searchable, self-compressing archive of your AI coding sessions"
  homepage "https://github.com/Cy130rg/xs"
  # The sums are the ones in the release's signed SHA256SUMS. This one is the Mac's; Linux has its own below.
  url "https://github.com/Cy130rg/xs/releases/download/v0.1.3/xs-v0.1.3-darwin-arm64.tar.gz"
  sha256 "6fc5f8b56f047e8599ff9a82200364ccccb06828112c51c9fb2cd2dd67346114"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64 # on an Intel Mac: build it from the source
  end

  on_linux do
    on_arm do
      url "https://github.com/Cy130rg/xs/releases/download/v0.1.3/xs-v0.1.3-linux-arm64.tar.gz"
      sha256 "6637631623a61c85104763b1114757a36e7ffc03f85f48433c238daf39e461cb"
    end
    on_intel do
      url "https://github.com/Cy130rg/xs/releases/download/v0.1.3/xs-v0.1.3-linux-amd64.tar.gz"
      sha256 "466f637edb09343d627babe02dac491a3add0e360d850b33ddd217d8f70782e4"
    end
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
