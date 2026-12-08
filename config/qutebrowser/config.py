config.load_autoconfig(False)

c.content.blocking.method = "both"
c.window.transparent = True

c.url.searchengines = {
    "DEFAULT": "https://duckduckgo.com/?q={}",
    "go": "https://www.google.com/search?q={}",
    "aw": "https://wiki.archlinux.org/index.php?search={}",
    "gh": "https://github.com/search?q={}",
    "yt": "https://www.youtube.com/results?search_query={}",
    "rt": "https://rutracker.org/forum/tracker.php?nm={}"
}

c.fileselect.handler = "external"
c.fileselect.single_file.command = ["zenity", "--file-selection", "--filename={}"]
c.fileselect.multiple_files.command = ["zenity", "--file-selection", "multiple", "--separator=|", "--filename={}"]
c.fileselect.folder.command = ["zenity", "--file-selection", "directory", "--filename={}"]

config.bind("=", "zoom-in")
config.bind("+", "zoom")

c.tabs.position = "left"
c.tabs.width = "15%"

c.editor.command = [
        "kitty",
        "--app-id",
        "floating_editor",
        "-o",
        "confirm_os_window_close=0",
        "-o",
        "remember_window_size=no",
        "-o",
        "initial_window_width=760",
        "-o",
        "initial_window_height=540",
        "-o",
        "window_padding_width=6",
        "-e",
        "nvim",
        "+call cursor({line}, {column})",
        "{file}",
]

config.source("theme.py")


