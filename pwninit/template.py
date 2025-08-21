#!/usr/bin/env python3

from pwn import ELF, process, remote, context, args, log, gdb

{bindings}


context.binary = elf


def conn():
    if args.REMOTE:
        r = remote("addr", 1337)
    else:
        r = process([elf.path])
        if args.GDB:
            log.debug("run in debug mode")
            context.terminal = [
                "zellij",
                "run",
                "-f",
                "--",
            ]  # run in new floating pane.
            gdb.attach(r)

    return r


def main():
    log.debug(args)
    r = conn()

    # good luck pwning :)

    r.interactive()


if __name__ == "__main__":
    main()
