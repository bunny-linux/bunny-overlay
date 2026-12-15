# Copyright 2026 Bunny Linux contributors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cargo

DESCRIPTION="One file describes your Gentoo system; bunny makes it so"
HOMEPAGE="https://github.com/bunny-linux/bunny-linux"
# bunny's source with the Rust crates it needs, made by the release workflow
# (signed with a GitHub attestation like the release's binary), so nothing
# else is downloaded while it builds.
SRC_URI="https://github.com/bunny-linux/bunny-linux/releases/download/v${PV}/${P}-source.tar.xz"

LICENSE="GPL-3"
# Licences of the Rust crates bunny is built from.
LICENSE+=" Apache-2.0 MIT Unicode-3.0 Unlicense"
SLOT="0"
KEYWORDS="amd64"

# bunny runs emerge and Portage's own Python library, takes btrfs snapshots,
# and reads security advisories with glsa-check.
RDEPEND="
	!app-admin/bunny-bin
	sys-apps/portage
	sys-fs/btrfs-progs
"

QA_FLAGS_IGNORED="usr/bin/bunny"

src_unpack() {
	default
	# The tarball's crates become cargo.eclass's local registry.
	mkdir -p "${ECARGO_HOME}" || die
	mv "${S}/vendor" "${ECARGO_VENDOR}" || die
	rm -r "${S}/.cargo" || die
	cargo_gen_config
}

src_compile() {
	cargo_src_compile -p bunny
}

src_install() {
	dobin "$(cargo_target_dir)/bunny"
	einstalldocs
}

pkg_postinst() {
	elog "Start with:  bunny import > bunny.toml"
	elog "The Guide:   https://bunny-linux.github.io/bunny-linux/guide/"
}
