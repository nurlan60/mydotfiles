-- Automatically switch keyboard layout
-------------------------------------------
local M = {}

local autocmd = vim.api.nvim_create_autocmd

local NORMAL_LAYOUT, get_command, change_command

NORMAL_LAYOUT = "English(US)"

get_command = "umbriel keyboard-layouts | grep '*' | tr -d '* '"
change_command = "umbriel msg action keyboard-layout-next"

local get_current_layout = function()
	local file = io.popen(get_command)
	local output = file:read()
	file:close()
	return output
end

local manage_layout = function(current_layout, layout_to_change)
	if current_layout ~= layout_to_change then
		vim.fn.jobstart(change_command)
	end
end

local saved_layout = get_current_layout()
-------------------------------------------

function M.setup()
	-- When leaving Insert Mode:
	-- 1. Save the current layout
	-- 2. Switch to the US layout
	autocmd("InsertLeave", {
		pattern = "*",
		callback = function()
			vim.schedule(function()
				saved_layout = get_current_layout()
				manage_layout(saved_layout, NORMAL_LAYOUT)
			end)
		end,
	})

	-- When Neovim gets focus:
	-- 1. Save the current layout
	-- 2. Switch to the US layout if Normal Mode or Visual Mode is the current mode
	autocmd({ "FocusGained", "CmdlineLeave" }, {
		pattern = "*",
		callback = function()
			vim.schedule(function()
				saved_layout = get_current_layout()
				local current_mode = vim.api.nvim_get_mode().mode
				if
					current_mode == "n"
					or current_mode == "no"
					or current_mode == "v"
					or current_mode == "V"
					or current_mode == "^V"
				then
					manage_layout(saved_layout, NORMAL_LAYOUT)
				end
			end)
		end,
	})

	-- When entering Insert Mode:
	-- 1. Switch to the previously saved layout
	autocmd({ "InsertEnter" }, {
		pattern = "*",
		callback = function()
			vim.schedule(function()
				manage_layout(NORMAL_LAYOUT, saved_layout)
			end)
		end,
	})
end

return M
