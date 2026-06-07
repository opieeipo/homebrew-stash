# SPDX-License-Identifier: Apache-2.0
cask "stash-gui" do
  version "0.3.0"
  sha256 "9d797d341ab3c856854d84c19afd0329879f507592efc5ed543a7bbb44f76919"

  url "https://github.com/opieeipo/stash/releases/download/v#{version}/Stash-GUI-#{version}-macOS-arm64.dmg"
  name "Stash"
  desc "Local-first encrypted manager for development environments (desktop app)"
  homepage "https://github.com/opieeipo/stash"

  depends_on arch: :arm64
  depends_on macos: ">= :big_sur"

  app "Stash.app"

  zap trash: [
    "~/.stash",
  ]

  caveats <<~EOS
    The vault lives at ~/.stash/vault.stash — `brew uninstall` keeps it;
    only `brew uninstall --zap` removes your vault. Back it up first.
  EOS
end
