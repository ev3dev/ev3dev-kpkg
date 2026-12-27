This is a script for building the official kernel packages for ev3dev on the EV3.

It needs Docker, git and `dpkg-dev`. To build the packages:

1. Update the `ev3-kernel` submodule, including its own `drivers/lego` submodule.
2. Add an entry to `ev3dev-ev3/changelog`. The name is
   `linux-source-<kernel version>`.
3. Run `./build-release test` to try it, or `./build-release` to also tag the
   kernel.

The packages and a `.changes` file end up in `build/`. Then update
[linux-latest-ev3dev-ev3](https://github.com/ev3dev/linux-latest-ev3dev-ev3).
