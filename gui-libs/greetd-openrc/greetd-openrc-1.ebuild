# Copyright 2026 Bunny Linux contributors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="An OpenRC service for greetd (Gentoo's package only has a systemd unit)"
HOMEPAGE="https://github.com/bunny-linux/bunny-overlay"
S="${WORKDIR}"

LICENSE="GPL-2"
SLOT="0"
KEYWORDS="amd64"

RDEPEND="
	gui-libs/greetd
	sys-apps/openrc
"

src_install() {
	newinitd "${FILESDIR}"/greetd.initd greetd
	newconfd "${FILESDIR}"/greetd.confd greetd
}

pkg_postinst() {
	elog "To start the login screen at boot:"
	elog "  rc-update add greetd default"
	elog "greetd uses the terminal in /etc/greetd/config.toml ([terminal] vt, 1 by"
	elog "default). If agetty runs there too, turn it off: rc-update del agetty.tty1 default"
}
