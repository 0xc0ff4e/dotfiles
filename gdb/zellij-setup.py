@register
class ZellijSetupCommand(GenericCommand):
    """Add zellij-setup command to GDB-GEF"""

    _cmdline_ = "zellij-setup"
    _syntax_ = f"{_cmdline_} #tty"
    # optionally
    _aliases_ = ["zellij"]
    _example_ = [
        "Prepare your setup and in the pane where you want to show context run 'tty'\nThen run zellij-setup #tty.\nprobably this is still buggy, but i wanted to play around with it.",
        f"{_cmdline_} 2",
        f"{_cmdline_} /dev/pts/3",
        f"{_aliases_} 4",
    ]

    # @only_if_gdb_running         # not required, ensures that the debug session is started
    def do_invoke(self, argv):
        self.dont_repeat()
        # let's say we want to print some info about the architecture of the current binary
        if len(argv) == 0:
            print(self._example_)
            return

        tty = argv[0]
        if not "/dev/pts/" in tty:
            try:
                tty_num = int(tty)
                tty = f"/dev/pts/{tty_num}"
            except ValueError:
                warn("Invalid command input.")
                return
        gdb.execute(f"gef config context.redirect {tty}")
