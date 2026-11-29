# Copyright 2026 Bunny Linux contributors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

# Fetched from git at the release tag, so there's no tarball checksum to keep
# up to date here.
inherit git-r3

DESCRIPTION="Screenshots of a window, a region or a monitor on Hyprland"
HOMEPAGE="https://github.com/Gustash/Hyprshot"
EGIT_REPO_URI="https://github.com/Gustash/Hyprshot.git"
EGIT_COMMIT="${PV}"

LICENSE="GPL-3"
SLOT="0"
KEYWORDS="~amd64"

# hyprctl comes with Hyprland itself, which lives in another repository
# (hyproverlay), so it isn't listed. gui-apps/hyprpicker, if installed, adds
# --freeze.
RDEPEND="
	app-misc/jq
	app-shells/bash
	gui-apps/grim
	gui-apps/slurp
	gui-apps/wl-clipboard
	x11-libs/libnotify
"

src_compile() { :; }

src_install() {
	dobin hyprshot
	dodoc README.md
}
