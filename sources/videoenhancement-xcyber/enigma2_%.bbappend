# X-CYBER OpenBH: Amlogic video enhancement controls.
FILESEXTRAPATHS:prepend := "${THISDIR}/files:"
SRC_URI:append:openbh:xcyber = " file://VideoEnhancement.py;subdir=xc-videoenhancement file://plugin.py;subdir=xc-videoenhancement file://__init__.py;subdir=xc-videoenhancement"
PKGR:enigma2-plugin-systemplugins-videoenhancement:openbh:xcyber = "${PR}.xcve1"
do_install:append:openbh:xcyber() {
    install -m 0644 ${UNPACKDIR}/xc-videoenhancement/*.py ${D}${libdir}/enigma2/python/Plugins/SystemPlugins/VideoEnhancement/
    rm -f ${D}${libdir}/enigma2/python/Plugins/SystemPlugins/VideoEnhancement/*.pyc
    ${PYTHON} -m compileall -q -b -f -s ${D} ${D}${libdir}/enigma2/python/Plugins/SystemPlugins/VideoEnhancement
}
