class Deckd < Formula
  desc "Live developer controls and diagrams for the Elgato Stream Deck"
  homepage "https://github.com/Topazoo/deckd"
  url "https://github.com/Topazoo/deckd/archive/refs/tags/v0.3.0.tar.gz"
  sha256 "bba9ae87abb7232b98bf9f63dbd7ed4ceda6b654e8a2ff7b92eed85743e7e3f6"
  license "MIT"

  depends_on "go" => :build
  depends_on macos: :ventura

  def install
    ENV["GOTOOLCHAIN"] = "auto"
    ENV["CGO_ENABLED"] = "1"
    ldflags = %W[
      -X github.com/topazoo/deckd/internal/version.Release=v#{version}
      -linkmode=external
      -extldflags=-Wl,-sectcreate,__TEXT,__info_plist,scripts/console-macos.plist
    ]
    system "go", "build", *std_go_args(ldflags:), "./cmd/deckd"
    # Node resolves import.meta.url through Homebrew's opt symlink, but leaves
    # argv[1] as typed. Compare physical paths when running the sample directly.
    inreplace "sdk/typescript/examples/cache.mjs" do |s|
      s.gsub! 'import { pathToFileURL } from "node:url";',
              "import { pathToFileURL } from \"node:url\";\nimport { existsSync, realpathSync } from \"node:fs\";"
      s.gsub! "import.meta.url === pathToFileURL(process.argv[1]).href",
              "existsSync(process.argv[1]) && import.meta.url === pathToFileURL(realpathSync(process.argv[1])).href"
    end

    # Preserve relative links in the guides and imports in the examples.
    pkgshare.install "sdk", "docs", "examples", "integrations", "app", "cmd", "deck", "internal", "scripts"
    pkgshare.install "go.mod", "go.sum", "EXTENDING.md", "README.md", "ARCHITECTURE.md", "SECURITY.md", "LICENSE"
    (pkgshare/".github").install ".github/workflows"
  end

  def caveats
    <<~EOS
      For the 15-key Console layout and Easel on first install, run
        deckd install -console -yes
      Quit and reopen the Stream Deck app and accept the profile if asked.
      Existing settings are preserved. For upgrades, run deckd install -yes
      again and restart the app. Use deckd doctor to check the installation.

      Layout and chat setup guides are in #{opt_pkgshare}/docs.
      Python, TypeScript and Ruby examples are in #{opt_pkgshare}/examples/tour.
    EOS
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/deckd --version")
    assert_match "__info_plist", shell_output("/usr/bin/otool -l #{bin}/deckd")
    assert_match "not copied", shell_output("#{bin}/deckd install -console")
    assert_path_exists pkgshare/"integrations/deck-easel/SKILL.md"
    assert_path_exists pkgshare/"sdk/python/deckd.py"
    assert_path_exists pkgshare/"sdk/typescript/deckd.mjs"
    assert_path_exists pkgshare/"examples/tour/timer.py"
    assert_path_exists pkgshare/"sdk/README.md"
    assert_path_exists pkgshare/"docs/console.md"
    settings = testpath/".config/deckd/config.json"
    refute_path_exists settings
    system bin/"deckd", "install", "-console", "-yes"
    assert_equal (pkgshare/"app/console.json").read, settings.read
    plugin = testpath/"Library/Application Support/com.elgato.StreamDeck/Plugins/com.topazoo.deckd.sdPlugin"
    assert_path_exists plugin/"manifest.json"
    assert_equal (bin/"deckd").sha256, (plugin/"bin/deckd").sha256
  end
end
