class Coslash < Formula
  desc "Attention layer for coding agents"
  homepage "https://github.com/centauri-ai/coslash"
  license "MIT"

  depends_on :macos

  # `brew audit` rejects url/sha256 inside on_arm/on_intel, so the architecture
  # is resolved here instead.
  if Hardware::CPU.arm?
    url "https://github.com/centauri-ai/coslash/releases/download/v0.5.3/coslash_v0.5.3_darwin_arm64.tar.gz"
    sha256 "b17be6bd7af573f0fbcb0104901de6b122dda8e039bd56a2538d684d7cc1acba"
  else
    url "https://github.com/centauri-ai/coslash/releases/download/v0.5.3/coslash_v0.5.3_darwin_amd64.tar.gz"
    sha256 "a334b199c27787b5967ee9432e02f0a54759c98c465d8b145b515c3de3ef2e60"
  end

  def install
    bin.install "coslash"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/coslash --version")
  end
end
