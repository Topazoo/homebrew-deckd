class Deckd < Formula
  desc "Elgato Stream Deck as a live panel for development work"
  homepage "https://github.com/Topazoo/deckd"
  url "https://github.com/Topazoo/deckd/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "c0cd8751ef218f86cfc3bf15a1b44e760378e73f130067ea8f1429a81f0a4d60"
  license "MIT"

  depends_on "go" => :build
  depends_on :macos

  def install
    # go.mod names the Go release deckd is built with (standard-library fixes govulncheck reports); fetch it if
    # Homebrew's Go is older.
    ENV["GOTOOLCHAIN"] = "auto"
    ldflags = "-s -w -X github.com/topazoo/deckd/internal/version.Release=v#{version}"
    system "go", "build", *std_go_args(ldflags:), "./cmd/deckd"
  end

  def caveats
    <<~EOS
      To put deckd on your Stream Deck, run:
        deckd install -yes
      then quit and reopen the Stream Deck app. Run it again after each upgrade.
      Settings live in ~/.config/deckd/config.json; deckd doctor checks the setup.
    EOS
  end

  test do
    # Builds the plugin around this binary and says where it would copy it, copying nothing.
    assert_match "not copied", shell_output("#{bin}/deckd install")
  end
end
