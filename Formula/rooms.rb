class Rooms < Formula
  desc "Folders with their own AI, notes and messages"
  homepage "https://github.com/Cy130rg/rooms"
  # The sum is the one in the release's signed SHA256SUMS. On Linux, use the install page.
  url "https://github.com/Cy130rg/rooms/releases/download/v0.1.0/rooms-v0.1.0-darwin-arm64.tar.gz"
  sha256 "7c14611afc8eccbf2ad18df53f9d755361baef557dc94e310b9d29d5173ff06a"
  license "Apache-2.0"

  depends_on arch: :arm64
  depends_on :macos

  # Rooms runs from ~/.local, where its service starts. rooms-install puts the files there.
  # Not straight into libexec: Homebrew would take README and LICENSE out of it.
  def install
    (libexec/"package").install Dir["*"]
    (bin/"rooms-install").write <<~SH
      #!/bin/sh
      exec sh "#{opt_libexec}/package/install.sh" "$@"
    SH
    chmod 0755, bin/"rooms-install"
  end

  def caveats
    <<~EOS
      (To remove Rooms one day, type this first: rooms uninstall)

      ROOMS IS NOT READY YET. One step is left, now and after each upgrade. Type:
        rooms-install
    EOS
  end

  test do
    assert_match "v#{version}", shell_output("#{libexec}/package/rooms version")
  end
end
