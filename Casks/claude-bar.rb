cask "claude-bar" do
  version "1.1.1"
  sha256 "e7d66c74cc520b51b8bf953c3fcaf96ce55532ea74e265b03849954ebe51ca99"

  url "https://github.com/LHner1/claude-bar/releases/download/v#{version}/ClaudeBar.zip"
  name "ClaudeBar"
  desc "Menu bar app for Claude Code sessions, plan limits and token usage"
  homepage "https://github.com/LHner1/claude-bar"

  depends_on macos: :sonoma

  app "ClaudeBar.app"

  # ClaudeBar is ad-hoc signed but not notarized, so Gatekeeper would refuse to open it.
  # Clearing the quarantine flag has the same effect as "Open Anyway" in System Settings.
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/ClaudeBar.app"],
        writable_paths: ["ClaudeBar.app"],
        writable_base:  :appdir
  end

  uninstall quit: "io.github.lhner1.ClaudeBar"

  zap trash: "~/.claude/claude-bar"

  caveats <<~EOS
    Connect ClaudeBar to the Claude Code status line (your current one keeps working):
      #{appdir}/ClaudeBar.app/Contents/Resources/statusline.sh enable

    Before uninstalling, restore your previous status line with:
      #{appdir}/ClaudeBar.app/Contents/Resources/statusline.sh disable
  EOS
end
