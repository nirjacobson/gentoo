# Copyright 1999-2025 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake

MY_P="mongo-c-driver-${PV}"

DESCRIPTION="BSON library from the MongoDB C driver (libbson 2.x)"
HOMEPAGE="https://github.com/mongodb/mongo-c-driver"
SRC_URI="https://github.com/mongodb/mongo-c-driver/releases/download/${PV}/${MY_P}.tar.gz"
S="${WORKDIR}/${MY_P}"

LICENSE="Apache-2.0"
SLOT="2"
KEYWORDS="amd64 arm64"
IUSE="static-libs"

BDEPEND="virtual/pkgconfig"

src_configure() {
	local mycmakeargs=(
		-DENABLE_MONGOC=OFF
		-DENABLE_SHARED=ON
		-DENABLE_STATIC=$(usex static-libs ON OFF)
		-DENABLE_TESTS=OFF
		-DENABLE_EXAMPLES=OFF
		-DENABLE_MAN_PAGES=OFF
		-DENABLE_HTML_DOCS=OFF
		-DENABLE_UNINSTALL=OFF
	)
	cmake_src_configure
}
