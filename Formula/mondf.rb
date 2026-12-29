class Mondf < Formula
  desc "Small dotfiles manager"
  homepage "https://gitlab.com/MilesONerd/mondf"
  version "0.4.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/MilesONerd/mondf/releases/download/v0.4.0/mondf-aarch64-macos-packaged", using: :nounzip
      sha256 "95bce8bc97bee87db88373f0b0aefbe158885b3dc162d11e628d7464e5965649"
    end

    on_intel do
      url "https://github.com/MilesONerd/mondf/releases/download/v0.4.0/mondf-x86_64-macos-packaged", using: :nounzip
      sha256 "50f529278b0154d511de76a61be0ea8a4ff89e506d6d5b32ca64cd292d804dcb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MilesONerd/mondf/releases/download/v0.4.0/mondf-aarch64-linux-musl-packaged", using: :nounzip
      sha256 "14529e9c00fbab42ad8c9d8bb0c98d6431b7be2e4d559de42db6434b53a67c5f"
    end

    on_intel do
      url "https://github.com/MilesONerd/mondf/releases/download/v0.4.0/mondf-x86_64-linux-musl-packaged", using: :nounzip
      sha256 "942d0b0fbc42607cc5daaac4927a63f03dcf6e77cf592239f13df728debf2197"
    end
  end

  def install
    bin.install Dir["mondf-*"].first => "mondf"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mondf --version")
  end
end
