# Security Policy

## Supported versions

There are no versioned releases. Only the latest commit on `main` is supported.

## Reporting a vulnerability

Please **do not** put the details of a security problem in a public issue.

If the [Security tab](https://github.com/ugurtheiron/numaker-m467-canfd/security) of this repository offers **Report a vulnerability**, use it; see GitHub's guide on [privately reporting a security vulnerability](https://docs.github.com/en/code-security/security-advisories/guidance-on-reporting-and-writing-information-about-vulnerabilities/privately-reporting-a-security-vulnerability). If that button is not there, open a public issue that says only that you have a security report and ask for a private channel.

A useful report names the affected file and function, the toolchain version, the frames, input or steps needed to reproduce, and the impact you expect. Say whether you reproduced it on a board. You can expect a first reply within a week. This is a personal project, so please be patient.

## Scope

In scope: code in this repository, for example

- the CAN FD receive path in `src/main.c`, such as frames from another node on the bus that cause out-of-bounds access or a crash;
- the serial menu on UART0;
- the way the `Makefile` downloads the BSP (`make bsp`).

Out of scope: Nuvoton's M460 BSP, the Arm toolchain and the board hardware. Please report those to Nuvoton or Arm.
