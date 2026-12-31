from os.path import basename

from kittens.tui.handler import result_handler


TMUX_KEYS = {
    'new_tab': b'\x1b[9001~',
    'previous_tab': b'\x1b[9002~',
    'next_tab': b'\x1b[9003~',
    'close_tab': b'\x1b[9004~',
}


def main(_args):
    pass


@result_handler(no_ui=True)
def handle_result(args, _answer, target_window_id, boss):
    action = args[1]
    window = boss.window_id_map.get(target_window_id)
    if window is None:
        return

    for process in window.child.foreground_processes:
        cmdline = process.get('cmdline')
        if cmdline and basename(cmdline[0]) == 'tmux':
            window.write_to_child(TMUX_KEYS[action])
            return

    getattr(boss, action)()
