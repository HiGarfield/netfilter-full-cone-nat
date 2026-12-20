ifneq ($(KERNELRELEASE),)

ccflags-y += -O3
obj-m = xt_FULLCONENAT.o

else

KVERSION = $(shell uname -r)
XTABLES_LIBDIR ?= $(shell pkg-config xtables --variable=xtlibdir)

%.so: %.o
	$(CC) -shared -o $@ $^ -lxtables
%.o: %.c
	$(CC) ${CFLAGS} -fPIC -c -o $@ $<

all: libipt_FULLCONENAT.so libip6t_FULLCONENAT.so
	$(MAKE) -C /lib/modules/$(KVERSION)/build M=$(CURDIR) modules
	$(CROSS_COMPILE)strip --strip-debug xt_FULLCONENAT.ko
clean:
	$(MAKE) -C /lib/modules/$(KVERSION)/build M=$(CURDIR) clean
	$(RM) libipt_FULLCONENAT.so libipt_FULLCONENAT.o libip6t_FULLCONENAT.so libip6t_FULLCONENAT.o
install: all
	@test -n "$(XTABLES_LIBDIR)" || \
		{ echo "XTABLES_LIBDIR is not set; install libxtables pkg-config data" >&2; exit 1; }
	install -m 0644 libipt_FULLCONENAT.so libip6t_FULLCONENAT.so "$(XTABLES_LIBDIR)/"
.PHONY: all clean install

endif
