ifneq ($(KERNELRELEASE),)
# kbuild part of makefile
ccflags-y := -I$(src)/inc
ccflags-y += -g	# add debugging info
obj-m := hello1.o hello2.o
else
# normal makefile
KDIR ?= /lib/modules/`uname -r`/build

default:
	$(MAKE) -C $(KDIR) M=$$PWD
	cp hello1.ko hello1.ko.unstripped
	cp hello2.ko hello2.ko.unstripped
	$(CROSS_COMPILE)strip -g hello1.ko	# strip only debugging info
	$(CROSS_COMPILE)strip -g hello2.ko

clean:
	$(MAKE) -C $(KDIR) M=$$PWD clean
	rm -f *.ko.unstripped

%.s %.i: %.c	# just use make hello1.s instead of objdump
	$(MAKE) -C $(KDIR) M=$$PWD $@
endif
