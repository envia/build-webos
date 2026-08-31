# glibc 2.41 (Debian 13 and other current hosts) supplies struct sched_attr
# through <sched.h>, which qemu/osdep.h pulls in via glib.h.  qemu 8.2.7 still
# defines the struct unconditionally in linux-user/syscall.c, so do_compile
# dies with "redefinition of 'struct sched_attr'".
#
# Only qemu-native hits this.  The target and nativesdk builds compile against
# the sysroot glibc (2.39), which predates the change, and qemu-system-native
# never compiles linux-user/syscall.c because its --target-list holds only
# *-softmmu targets.

FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

SRC_URI += "file://0001-linux-user-guard-struct-sched_attr-for-glibc-2.41.patch"
