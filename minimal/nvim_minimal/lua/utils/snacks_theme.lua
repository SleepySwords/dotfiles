local M = {}

function M.get_snacks_theme(opts)
    opts = opts or {}

    local bottom = opts.prompt_position == 'bottom'

    local theme_opts = {
        layout = {
            reverse = bottom,
            layout = {
                box = 'horizontal',
                width = 0.9,
                height = 0.95,
                border = 'none',
                backdrop = false,

                {
                    box = 'vertical',
                    width = 0.5,
                    title = '{title} {live} {flags}',
                    title_pos = 'center',
                    border = {
                        '┌', '─', '┬', '│', '┴', '─', '└', '│'
                    },
                    {
                        win = 'input',
                        height = 1,
                        border = 'bottom',
                    },
                    {
                        win = 'list',
                        border = 'none',
                    },
                },
                {
                    win = 'preview',
                    width = 0.5,
                    border = {
                        '', '─', '┐', '│', '┘', '─', '', ''
                    },
                    title = '{preview}',
                    title_pos = 'center',
                },
            },
        },
    }

    opts = vim.deepcopy(opts)
    opts.prompt_position = nil

    return vim.tbl_deep_extend('force', theme_opts, opts)
end

return M
