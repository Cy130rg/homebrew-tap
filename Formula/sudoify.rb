class Sudoify < Formula
  desc "Run your AI's list of commands yourself, each with its reason"
  homepage "https://github.com/Cy130rg/sudoify"
  # The sums are the ones in the release's signed SHA256SUMS. This one is the Mac's; Linux has its own below.
  url "https://github.com/Cy130rg/sudoify/releases/download/v0.2.0/sudoify-v0.2.0-darwin-arm64.tar.gz"
  sha256 "6aeb55f4f79160d70fa8f1631ac9b1022c3c1de26871d180d04f0cf5c8e4d052"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64 # on an Intel Mac: build it from the source
  end

  on_linux do
    on_arm do
      url "https://github.com/Cy130rg/sudoify/releases/download/v0.2.0/sudoify-v0.2.0-linux-arm64.tar.gz"
      sha256 "3656dd9464f819e65bf5dee82ad6cf64d159c4ee173223f091ea48332536742d"
    end
    on_intel do
      url "https://github.com/Cy130rg/sudoify/releases/download/v0.2.0/sudoify-v0.2.0-linux-amd64.tar.gz"
      sha256 "3772b012323dcecd10fff35d4cdb1062f6bf851639fc07eb72cd1d667f0dd83f"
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
