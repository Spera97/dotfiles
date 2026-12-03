vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.laststatus = 2
vim.opt.showmode = false

local c = dofile(vim.fn.expand("~/.config/nvim/colors.lua"))

-- Statusline colors (directory -> filename -> rest)
vim.api.nvim_set_hl(0, "StatusDir",      { fg = c.bg, bg = c.bright_black })
vim.api.nvim_set_hl(0, "StatusDirToFile",{ fg = c.bright_black, bg = c.accent })
vim.api.nvim_set_hl(0, "StatusFile",     { fg = c.bg, bg = c.accent, bold = true })
vim.api.nvim_set_hl(0, "StatusFileToBg", { fg = c.accent, bg = c.bg })
vim.api.nvim_set_hl(0, "StatusRest",     { fg = c.fg, bg = c.bg })

local sep = "\u{e0bc}" -- '>' - "\u{e0b0}"; '/' - "\u{e0bc}"

vim.opt.statusline = table.concat({
    "%#StatusDir# %{expand('%:p:h')}/ ",
    "%#StatusDirToFile#", sep,
    "%#StatusFile# %t%m%r ",
    "%#StatusFileToBg#", sep,
    "%#StatusRest#%=",
    " %y | %l:%c ",
})

-- Bottom cmdline mode indicator colors
vim.api.nvim_set_hl(0, "CmdModeNormal",  { fg = c.accent, bold = true })
vim.api.nvim_set_hl(0, "CmdModeInsert",  { fg = c.bright_green, bold = true })
vim.api.nvim_set_hl(0, "CmdModeVisual",  { fg = c.bright_magenta, bold = true })
vim.api.nvim_set_hl(0, "CmdModeReplace", { fg = c.bright_red, bold = true })

local modes = {
    ["n"]   = { "-- NORMAL --",       "CmdModeNormal" },
    ["no"]  = { "-- NORMAL --",       "CmdModeNormal" },
    ["v"]   = { "-- VISUAL --",       "CmdModeVisual" },
    ["V"]   = { "-- VISUAL LINE --",  "CmdModeVisual" },
    ["\22"] = { "-- VISUAL BLOCK --", "CmdModeVisual" },
    ["s"]   = { "-- SELECT --",       "CmdModeVisual" },
    ["S"]   = { "-- SELECT LINE --",  "CmdModeVisual" },
    ["\19"] = { "-- SELECT BLOCK --", "CmdModeVisual" },
    ["i"]   = { "-- INSERT --",       "CmdModeInsert" },
    ["ic"]  = { "-- INSERT --",       "CmdModeInsert" },
    ["R"]   = { "-- REPLACE --",      "CmdModeReplace" },
    ["Rv"]  = { "-- V-REPLACE --",    "CmdModeReplace" },
}

local function show_current_mode()
    local m = vim.api.nvim_get_mode().mode
    if m == "c" then return end
    local info = modes[m] or { "-- " .. m .. " --", "CmdModeNormal" }
    vim.api.nvim_echo({ { info[1], info[2] } }, false, {})
end

vim.api.nvim_create_autocmd({ "VimEnter", "BufEnter", "ModeChanged" }, {
    callback = show_current_mode,
})

-- Allow Normal/Visual mode commands to work when Serbian Cyrillic layout is active
--vim.opt.langmap = table.concat({
--    "ФИСВУАПРШОЛДТЩЗЙКЫЕГМЦЧНЯ;ABCDEFGHIJKLMNOPQRSTUVWXYZ",
--    "фисвуапршолђтшзјкљегмцчња;abcdefghijklmnopqrstuvwxyz",
--    "љq,њw,еe,рr,тt,зz,уu,иi,оo,пp,аa,сs,дd,фf,гg,хh,јj,кk,лl,џx,цc,вv,бb,нn,мm",
--    "ЉQ,ЊW,ЕE,РR,ТT,ЗZ,УU,ИI,ОO,ПP,АA,СS,ДD,ФF,ГG,ХH,ЈJ,КK,ЛL,ЏX,ЦC,ВV,БB,НN,МM",
--    "ч\\;,Ч\\:,ћ\\',Ћ\\\",ж\\\\,Ж\\|,ш\\[,Ш\\{,ђ\\],Ђ\\}",
--}, ",")





