config.load_autoconfig(False)

c.content.blocking.method = "both"
c.window.transparent = True

c.url.searchengines = {
    "DEFAULT": "https://duckduckgo.com/?q={}",
    "aw": "https://wiki.archlinux.org/index.php?search={}",
    "gh": "https://github.com/search?q={}",
    "yt": "https://www.youtube.com/results?search_query={}",
}

config.bind("=", "zoom-in")
config.bind("+", "zoom")

config.source("theme.py")


