Header:children_add(function()
	if ya.target_family() ~= "unix" then
		return ""
	end
	return ui.Span(ya.user_name() .. "@" .. ya.host_name() .. ":"):fg("blue")
end, 500, Header.LEFT)

-- cross-instance yank
require("session"):setup({
	sync_yanked = true,
})

-- require("rclone"):setup()

require("whoosh"):setup({
	bookmarks = {
    -- local
		{ tag = "mydotfiles", path = "~/mydotfiles",   key = "g" },
		{ tag = "bin",        path = "~/.local/bin",   key = "b" },
		{ tag = "yazi",       path = "~/.config/yazi", key = "y" },
		{ tag = "nvim",       path = "~/.config/nvim", key = "v" },
		{ tag = "Documents",  path = "~/Documents",    key = "o" },
    -- remote
		{ tag = "desk",       path = "sftp://desk",    key = "k" },
		{ tag = "rpi",        path = "sftp://rpi",     key = "p" },
		{ tag = "rog",        path = "sftp://rog",     key = "r" },
		{ tag = "asus",       path = "sftp://asus",    key = "a" },
		{ tag = "mac",        path = "sftp://mac",     key = "m" },
		{ tag = "mini",       path = "sftp://mini",    key = "h" },
    { tag = "work",       path = "sftp://work",    key = "w" },
    -- { tag = "dropbox",  path = "rclone://dropbox",  key = "D" },
    -- { tag = "google",   path = "rclone://google",   key = "G" },
    -- { tag = "onedrive", path = "rclone://onedrive", key = "O" },
	},
})
