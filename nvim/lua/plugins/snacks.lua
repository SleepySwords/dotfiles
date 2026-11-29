local open_ft = require('keybindings').open_ft

return {
    'folke/snacks.nvim',
    priority = 1000,
    branch = "main",
    lazy = false,
    keys = {
        { '<leader>az', function() require("snacks").zen() end },
        { '<leader>g',  function() require("snacks").lazygit() end, mode = 'n', desc = 'Open lazygit' },
        {
            open_ft.key,
            function()
                require("snacks").explorer({
                    layout = { layout = { position = "right" }, preset = "sidebar" },
                    jump = { close = true },
                });
            end,
            mode = 'n',
            desc = open_ft.desc,
        },
    },
    opts = {
        picker = {
            win = {
                input = {
                    keys = {
                        ['<C-d>'] = { 'preview_scroll_down', mode = { 'i', 'n' } },
                        ['<C-u>'] = { 'preview_scroll_up', mode = { 'i', 'n' } },
                        ['<C-f>'] = { 'list_scroll_down', mode = { 'i', 'n' } },
                        ['<C-b>'] = { 'list_scroll_up', mode = { 'i', 'n' } },
                    },
                },
            },
            layout = {
                cycle = true,
                preset = 'custom',
            },
            layouts = {
                custom = require('utils.snacks_theme').get_snacks_theme().layout,
            },
        },
        zen = {
            toggles = {
                dim = false,
            }
        },
        lazygit = {
            config = {
                git = {
                    paging = {
                        pager = "delta --features \"nvim\" --paging=never"
                    }
                }
            }
        },
        image = {
            enabled = false,
            math = {
                enabled = false,
                typst = {
                    tpl = [[
        #set page(width: auto, height: auto, margin: (x: 2pt, y: 2pt))
        #show math.equation.where(block: false): set text(top-edge: "bounds", bottom-edge: "bounds")
        #set text(size: 10pt, fill: rgb("${color}"))
        ${header}
        ${content}]],
                },
                latex = {
                    font_size = "Large",
                    packages = { "amsmath", "amssymb", "amsfonts", "amscd", "mathtools" },
                    tpl = [[
        \documentclass[preview,border=0pt,varwidth,12pt]{standalone}
        \usepackage{${packages}}
        \begin{document}
        ${header}
        { \${font_size} \selectfont
          \color[HTML]{${color}}
        ${content}}
        \end{document}]],
                },
            },
        }
    },
}
