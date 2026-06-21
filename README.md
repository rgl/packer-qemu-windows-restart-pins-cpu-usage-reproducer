# About

This shows that the packer-plugin-qemu 1.1.5 pins the cpu when it restarts the machine using the [`ssh` communicator](https://developer.hashicorp.com/packer/docs/communicators/ssh).

This started to happen in [packer-plugin-qemu 1.1.5](https://github.com/hashicorp/packer-plugin-qemu/releases/tag/v1.1.5).

**NB** [packer-plugin-qemu 1.1.4](https://github.com/hashicorp/packer-plugin-qemu/releases/tag/v1.1.4) does not have this problem.

This is related with:

* [hashicorp/packer-plugin-qemu/issues#246](https://github.com/hashicorp/packer-plugin-qemu/issues/246)
* [hashicorp/packer#13483](https://github.com/hashicorp/packer/issues/13483)

# Usage (Ubuntu 24.04)

Install packer, qemu/kvm, docker, make, vagrant and the [Windows 2022 UEFI vagrant box](https://github.com/rgl/windows-vagrant).

Run the test:

```bash
make
```

And observe that the packer-qemu plugin is using a lot of cpu.

Edit the [`test.pkr.hcl` file](test.pkr.hcl) by changing `version = "1.1.5"` to `version = "1.1.4"`.

Run the test again:

```bash
make
```

And observe that the problem no longer happens.
