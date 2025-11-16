################################################################################
#
# helloworld-example
#
################################################################################

HELLOWORLD_EXAMPLE_VERSION = 1.0
HELLOWORLD_EXAMPLE_SITE = $(TOPDIR)/package/helloworld-example
HELLOWORLD_EXAMPLE_SITE_METHOD = local
HELLOWORLD_EXAMPLE_LICENSE = MIT
HELLOWORLD_EXAMPLE_LICENSE_FILES = LICENSE

define HELLOWORLD_EXAMPLE_BUILD_CMDS
	$(TARGET_MAKE_ENV) $(MAKE) $(TARGET_CONFIGURE_OPTS) CROSS_COMPILE=$(TARGET_CROSS) -C $(@D)
endef

define HELLOWORLD_EXAMPLE_INSTALL_TARGET_CMDS
	$(TARGET_MAKE_ENV) $(MAKE) DESTDIR=$(TARGET_DIR) -C $(@D) install
endef

$(eval $(generic-package))

