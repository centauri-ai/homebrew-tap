class Coslash < Formula
  desc "Attention layer for coding agents"
  homepage "https://github.com/centauri-ai/coslash"
  license "MIT"

  depends_on :macos

  # `brew audit` rejects url/sha256 inside on_arm/on_intel, so the architecture
  # is resolved here instead.
  if Hardware::CPU.arm?
    url "https://github.com/centauri-ai/coslash/releases/download/v0.5.2/coslash_v0.5.2_darwin_arm64.tar.gz"
    sha256 "59d98199b77fb82fb42d823f5475a8ea62bff0c0a7eeb90d4fba89c9eb8f9af0"
  else
    url "https://github.com/centauri-ai/coslash/releases/download/v0.5.2/coslash_v0.5.2_darwin_amd64.tar.gz"
    sha256 "5587f8be062a472d57b68a5ae146d0c0a339daf7de0e0b4984084ffa257e1187"
  end

  def install
    bin.install "coslash"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/coslash --version")
  end
end
