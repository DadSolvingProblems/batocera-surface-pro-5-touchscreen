# Surface Pro 5 touchscreen driver · v1.0.1

**Use only with the 2017 Surface Pro 5, Batocera 44 x86_64 and the matching Linux 7.2.8 kernel build.** This is an unsigned external kernel module. It can taint the kernel. Other models, kernels and architectures are untested. Keep a keyboard and a recovery boot drive available.

The included ipts.ko is the exact file that produced real touch events after a live reload. The tester confirmed that portrait taps landed correctly. The original build had registered a touchscreen but rejected input with error -22. Only that earlier build was checked at startup. A clean rebuild, patched startup after reboot, formal four-corner test and combined game touch/microphone test remain unverified.

**[Driver page](https://dadsolvingproblems.github.io/batocera-surface-pro-5-touchscreen/) · [Download the compiled ZIP](https://github.com/DadSolvingProblems/batocera-surface-pro-5-touchscreen/releases/download/v1.0.1/Surface-Pro-5-IPTS-Batocera-44-Linux-7.2.8-x86_64-v1.0.1.zip) · [Checksum](https://github.com/DadSolvingProblems/batocera-surface-pro-5-touchscreen/releases/download/v1.0.1/Surface-Pro-5-IPTS-Batocera-44-Linux-7.2.8-x86_64-v1.0.1.zip.sha256)**

Use the named release ZIP for the compiled module. GitHub’s automatic source downloads omit the binary and its package manifest.

## Start here

1. Extract the whole ZIP. On Linux run `sha256sum -c SHA256SUMS` in the extracted directory. On macOS use `shasum -a 256 -c SHA256SUMS`. Stop on any mismatch.
2. Read [INSTALL.md](INSTALL.md) for dependencies, a temporary test and recovery. This package does not install a startup service. You need the separate Linux Surface iptsd 3.1.1 daemon and Surface Pro 5 preset.
3. See [BUILD.md](BUILD.md) for the source, matching inputs and build procedure. See [NOTICES.md](NOTICES.md) for attribution and licensing.

Module SHA-256 — `cd54c4f1f782211a2f89bd2bb1b807a227e5b8d5b7e1ee466064ef8085b22dd1`

[Source project](https://github.com/DadSolvingProblems/batocera-surface-pro-5-touchscreen)
