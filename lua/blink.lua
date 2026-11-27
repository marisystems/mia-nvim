vim.pack.add({
  'https://github.com/saghen/blink.lib',
  'https://github.com/saghen/blink.cmp',
})

local cmp = require('blink.cmp')
cmp.build():pwait()

cmp.setup({
    completion = {
        menu = {
            auto_show = true,
            border = "rounded",
            draw = {
                components = {
                    -- Use icons from mini
                    kind_icon = {
                        text = function(ctx)
                            local kind_icon, _, _ = require("mini.icons").get('lsp', ctx.kind)
                            return kind_icon
                        end,

                        -- Use mini.icons highlights
                        highlight = function(ctx)
                            local _, hl, _ = require("mini.icons").get('lsp', ctx.kind)
                            return hl
                        end,
                    },
                    kind = {
                        highlight = function(ctx)
                            local _, hl, _ = require("mini.icons").get('lsp', ctx.kind)
                            return hl
                        end,
                    }
                }

            }
        },

        documentation = {
            auto_show = true,
            window = {
                border = 'single'
            }
        },
    },


    signature = {
        enabled = true,
        window = {
            border = 'single',
        },
    },
})
