ifneq ($(KERNELRELEASE),)

ccflags-y += -O3
obj-m = xt_FULLCONENAT.o

else

KVERSION = $(shell uname -r)
XTABLES_LIBDIR ?= $(shell pkg-config xtables --variable=xtlibdir)

%.so: %.o
	$(CC) -shared -lxtables -o $@ $^
%.o: %.c
	$(CC) ${CFLAGS} -fPIC -c -o $@ $<

all: libipt_FULLCONENAT.so libip6t_FULLCONENAT.so
	$(MAKE) -C /lib/modules/$(KVERSION)/build M=$(CURDIR) modules
	strip --strip-debug xt_FULLCONENAT.ko
clean:
	$(MAKE) -C /lib/modules/$(KVERSION)/build M=$(PWD) clean
	$(RM) libipt_FULLCONENAT.so libipt_FULLCONENAT.o libip6t_FULLCONENAT.so libip6t_FULLCONENAT.o
install: all
	install -m 0644 libipt_FULLCONENAT.so libip6t_FULLCONENAT.so $(XTABLES_LIBDIR)/
.PHONY: all clean install

endif