# Installation

Exercism tests J solutions with J 9.7, so install J 9.7 to make sure your solutions behave the same locally as on the website.

## Linux and macOS

Run the install script in a terminal:

```shell
curl -fsSL jsoftware.com/download/j9.7/jinstall.sh | sh -s
```

This installs J into `~/j9.7`, together with the JQt IDE and all addons.
Start a J console with:

```shell
~/j9.7/bin/jconsole
```

On Linux, you can instead do a system-wide install, which puts an `ijconsole` command on your `PATH`:

```shell
curl -fsSL jsoftware.com/download/j9.7/jinstall.sh | sudo sh -s -- -p /usr
```

For other options, see the [installation instructions for Linux and macOS][unix-link].

## Windows

Download and run the All-in-One installer: [j9.7_win64.exe][win64-link], or [j9.7_winarm64_slim.exe][winarm64-link] on ARM.
When asked, choose to install 'just for me': it doesn't need admin rights, now or when you update addons later.

To finish the installation, open Jqt from the Start menu (the green J icon) and enter:

```j
   load 'pacman'
   'install' jpkg '*'
   exit 0
```

This installs all addons.
For more details, see the [installation instructions for Windows][aio-link].

## The unit test framework

The tests use the `general/unittest` addon.
The installation steps above include it, but if you installed J without addons, open a J console and enter:

```j
   load 'pacman'
   'update' jpkg ''
   'install' jpkg 'general/unittest'
   exit 0
```

~~~~exercism/caution
If you have Java installed, typing `jconsole` may start the Java Monitoring and Management Console instead of J, because both use the same name.
Start J with `ijconsole` (after a system-wide Linux install) or with the full path to J's console (e.g. `~/j9.7/bin/jconsole`) instead.
~~~~

[unix-link]: https://code.jsoftware.com/wiki/System/Installation/J9.7/Unix
[aio-link]: https://code.jsoftware.com/wiki/System/Installation/J9.7/AIO
[win64-link]: https://www.jsoftware.com/download/j9.7/install/j9.7_win64.exe
[winarm64-link]: https://www.jsoftware.com/download/j9.7/install/j9.7_winarm64_slim.exe
