config.load_autoconfig(False)

c.content.blocking.method = "both"
c.window.transparent = True

c.url.searchengines = {
    "DEFAULT": "https://duckduckgo.com/?q={}",
    "go": "https://www.google.com/search?q={}",
    "aw": "https://wiki.archlinux.org/index.php?search={}",
    "gh": "https://github.com/search?q={}",
    "yt": "https://www.youtube.com/results?search_query={}",
}

c.fileselect.handler = "external"
c.fileselect.single_file.command = ["zenity", "--file-selection", "--filename={}"]
c.fileselect.multiple_files.command = ["zenity", "--file-selection", "multiple", "--separator=|", "--filename={}"]
c.fileselect.folder.command = ["zenity", "--file-selection", "directory", "--filename={}"]

config.bind("=", "zoom-in")
config.bind("+", "zoom")

c.tabs.position = "left"
c.tabs.width = "15%"

config.source("theme.py")


