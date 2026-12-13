cask "aerospace-perf" do
  version "0.22.1-Beta-perf2"
  sha256 "83e7d0ea0e3375e93cc687445aef7b89e902e16e95ad87175e95846a2363356f"

  url "https://github.com/scarbone98/AeroSpace/releases/download/v#{version}/AeroSpace-v#{version}-arm64.zip"
  name "AeroSpace Performance Fork"
  desc "Tiling window manager with optimized window layout and CLI performance"
  homepage "https://github.com/scarbone98/AeroSpace/tree/perf/fast-ax-layout"

  conflicts_with cask: ["aerospace", "aerospace-dev"]
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "AeroSpace-v#{version}/AeroSpace.app"
  binary "AeroSpace-v#{version}/bin/aerospace"
  binary "AeroSpace-v#{version}/shell-completion/zsh/_aerospace", target: "#{HOMEBREW_PREFIX}/share/zsh/site-functions/_aerospace"
  binary "AeroSpace-v#{version}/shell-completion/bash/aerospace", target: "#{HOMEBREW_PREFIX}/etc/bash_completion.d/aerospace"
  binary "AeroSpace-v#{version}/shell-completion/fish/aerospace.fish", target: "#{HOMEBREW_PREFIX}/share/fish/vendor_completions.d/aerospace.fish"
  Dir["#{staged_path}/AeroSpace-v#{version}/manpage/*.1"].each { |man| manpage man }

  caveats <<~EOS
    This is an ad-hoc signed build of the scarbone98 fork.
    Open AeroSpace and grant Accessibility access in System Settings.
  EOS
end
