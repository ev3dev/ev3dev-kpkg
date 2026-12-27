This is a script for building the official kernel packages for ev3dev on the EV3.

It needs Docker, git and `dpkg-dev`. To build the packages:

1. Update the `ev3-kernel` submodule, including its own `drivers/lego` submodule.
2. Add an entry to `ev3dev-ev3/changelog`. The name is
   `linux-source-<kernel version>`.
3. Run `./build-release test` to try it, or `./build-release` to also tag the
   kernel.

The packages and a `.changes` file end up in `build/`.

To publish the packages, push a tag with the distribution, kernel version and
revision, for example `ev3dev-trixie/6.18.68-ev3dev-3.0.0-ev3_1`. GitHub Actions
builds and uploads them.

Then update [linux-latest-ev3dev-ev3](https://github.com/ev3dev/linux-latest-ev3dev-ev3),
so that `apt upgrade` installs the new kernel.
