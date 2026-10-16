cask "ptype" do
  version "0.2.3.1"

  on_arm do
    sha256 "3922f0eb6557bec430ac6200079db97f8b451485de4b8452b63961b16b83c234"
    url "https://github.com/rohanhariharan/ptype-releases/releases/download/v0.2.3.1/ptype_0.2.3_aarch64.dmg"
  end
  on_intel do
    sha256 "412196b01fda91dad14e1dbc1d36eda299d0a8d56fec8147f18b52df134e0688"
    url "https://github.com/rohanhariharan/ptype-releases/releases/download/v0.2.3.1/ptype_0.2.3_x64.dmg"
  end

  name "ptype"
  desc "Local-first AI cockpit: projects, a real file-writing agent, and an MCP server"
  homepage "https://ptype.app"

  livecheck do
    url "https://github.com/rohanhariharan/ptype-releases/releases/latest"
    strategy :github_latest
  end

  app "ptype.app"

  # ptype isn't notarized yet. Clear the quarantine flag and ad-hoc sign the
  # bundle so it opens with no "unidentified developer" / "damaged" dialog.
  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/ptype.app"],
        must_succeed: false
    run "/usr/bin/codesign",
        args:         ["--force", "--deep", "--sign", "-", "{{appdir}}/ptype.app"],
        must_succeed: false
  end

  caveats <<~EOS
    ptype ships a local engine and needs Node.js 20+:
      brew install node
    Chat and the agent also want a model provider — Ollama is the default:
      brew install --cask ollama   # then: ollama pull llama3.1:latest
  EOS
end
