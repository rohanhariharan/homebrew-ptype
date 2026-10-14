cask "ptype" do
  version "0.2.2"

  on_arm do
    sha256 "6e496a12a68c822ad6f18c2d407de790ae9c0796dc08f6e7632c8f4f3efa5ae0"
    url "https://github.com/rohanhariharan/ptype/releases/download/v#{version}/ptype_#{version}_aarch64.dmg",
        verified: "github.com/rohanhariharan/ptype/"
  end
  on_intel do
    sha256 "5556b8f12b9347a4d668654d01f381c0099ed65dc8e68ca9b7e591985e383cba"
    url "https://github.com/rohanhariharan/ptype/releases/download/v#{version}/ptype_#{version}_x64.dmg",
        verified: "github.com/rohanhariharan/ptype/"
  end

  name "ptype"
  desc "Local-first AI cockpit: projects, a real file-writing agent, and an MCP server"
  homepage "https://ptype.app"

  livecheck do
    url "https://github.com/rohanhariharan/ptype/releases/latest"
    strategy :github_latest
  end

  app "ptype.app"

  # ptype isn't notarized yet. Strip the quarantine flag and ad-hoc sign the
  # bundle so it launches with no "unidentified developer" / "damaged" dialog.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/ptype.app"]
    system_command "/usr/bin/codesign",
                   args: ["--force", "--deep", "--sign", "-", "#{appdir}/ptype.app"]
  end

  caveats <<~EOS
    ptype ships a local engine and needs Node.js 20+:
      brew install node
    Chat and the agent also want a model provider — Ollama is the default:
      brew install --cask ollama   # then: ollama pull llama3.1:latest
  EOS
end
