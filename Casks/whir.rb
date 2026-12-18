cask "whir" do
  version "0.3"
  sha256 "2cffc906668bf533ec91103f5d151f420e773b2df1bde376caf3287852c7837d"

  url "https://ptype.app/downloads/whir-#{version}-macos-universal.zip"
  name "Whir"
  desc "Terminal for coding agents that shows which one needs you"
  homepage "https://github.com/rohanhariharan/whir"

  depends_on macos: :sonoma

  app "Whir.app"

  # Whir isn't signed by Apple yet. Clear the quarantine flag and ad-hoc sign the
  # bundle so it opens with no "unidentified developer" or "damaged" dialog.
  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/Whir.app"],
        must_succeed: false
    run "/usr/bin/codesign",
        args:         ["--force", "--deep", "--sign", "-", "{{appdir}}/Whir.app"],
        must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/whir",
    "~/Library/Preferences/dev.ptype.whir.plist",
    "~/Library/Saved Application State/dev.ptype.whir.savedState",
  ]
end
