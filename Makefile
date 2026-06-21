# Disable builtin rules and variables since they aren't used
# This makes the output of "make -d" much easier to follow and speeds up evaluation
# NB you can use make --print-data-base --dry-run to troubleshoot this Makefile.
MAKEFLAGS+= --no-builtin-rules
MAKEFLAGS+= --no-builtin-variables

.PHONY: build

build:
	CHECKPOINT_DISABLE=1 PACKER_LOG=1 PACKER_LOG_PATH=packer-init.log \
		packer init test.pkr.hcl
	CHECKPOINT_DISABLE=1 PACKER_LOG=1 PACKER_LOG_PATH=packer.log \
  	PKR_VAR_disk_image="${HOME}/.vagrant.d/boxes/windows-2022-uefi-amd64/0.0.0/libvirt/box_0.img" \
		packer build -only=qemu.test -on-error=abort test.pkr.hcl
