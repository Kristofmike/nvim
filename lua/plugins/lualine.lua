
--return {
--  -- Set lualine as statusline
--  'nvim-lualine/lualine.nvim',
--  -- See `:help lualine.txt`
--  opts = {
--    options = {
--      icons_enabled = false,
--      theme = 'onedark',
--      component_separators = '|',
--      section_separators = '',
--    },
--  },
--}
-- lualine.lua (inside lua/plugins/)
return {
  "nvim-lualine/lualine.nvim",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  config = function()
    -- Directly place the custom lualine configuration here
    
    local lualine = require('lualine')

    -- Color table for highlights
    local colors = {
      bg       = '#202328',
      fg       = '#bbc2cf',
      yellow   = '#ECBE7B',
      cyan     = '#008080',
      darkblue = '#081633',
      green    = '#98be65',
      orange   = '#FF8800',
      violet   = '#a9a1e1',
      magenta  = '#c678dd',
      blue     = '#51afef',
      red      = '#ec5f67',
      blue2    = '#2D4F67',
      yellow2  = '#DCA561',
      fujiWhite = '#DCD7BA',
      springBlue = '#7FB4CA',
    }

    local conditions = {
      buffer_not_empty = function()
        return vim.fn.empty(vim.fn.expand('%:t')) ~= 1
      end,
      hide_in_width = function()
        return vim.fn.winwidth(0) > 80
      end,
      check_git_workspace = function()
        local filepath = vim.fn.expand('%:p:h')
        local gitdir = vim.fn.finddir('.git', filepath .. ';')
        return gitdir and #gitdir > 0 and #gitdir < #filepath
      end,
    }

    -- Config
    local config = {
      options = {
        component_separators = '',
        section_separators = '',
        theme = {
          normal = { c = { fg = colors.fg, bg = colors.bg } },
          inactive = { c = { fg = colors.fg, bg = colors.bg } },
        },
      },
      sections = {
        lualine_a = {},
        lualine_b = {},
        lualine_y = {},
        lualine_z = {},
        lualine_c = {},
        lualine_x = {},
      },
      inactive_sections = {
        lualine_a = {},
        lualine_b = {},
        lualine_y = {},
        lualine_z = {},
        lualine_c = {},
        lualine_x = {},
      },
    }

    -- Insert components in lualine_c (left section)
    local function ins_left(component)
      table.insert(config.sections.lualine_c, component)
    end

    -- Insert components in lualine_x (right section)
    local function ins_right(component)
      table.insert(config.sections.lualine_x, component)
    end

    -- Add components
    ins_left {
      function()
        return '▊'
      end,
      color = { fg = colors.blue2 },
      padding = { left = 0, right = 1 },
    }

    ins_left {
      function()
        --return ''
        return '󰣇'
      end,
      color = function()
        local mode_color = {
          n = colors.blue, i = colors.green, v = colors.blue, [''] = colors.blue, V = colors.blue,
          c = colors.magenta, no = colors.red, s = colors.orange, S = colors.orange, [''] = colors.orange,
          ic = colors.yellow, R = colors.violet, Rv = colors.violet, cv = colors.red, ce = colors.red,
          r = colors.cyan, rm = colors.cyan, ['r?'] = colors.cyan, ['!'] = colors.red, t = colors.red,
        }
        return { fg = mode_color[vim.fn.mode()] }
      end,
      padding = { right = 1 },
    }

    ins_left {
      'filesize',
      cond = conditions.buffer_not_empty,
    }

    ins_left {
      'filename',
      cond = conditions.buffer_not_empty,
      color = { fg = colors.fujiWhite, gui = 'bold' },
    }

    ins_left { 'location' }
    ins_left { 'progress', color = { fg = colors.fg, gui = 'bold' } }

    ins_left {
      'diagnostics',
      sources = { 'nvim_diagnostic' },
      symbols = { error = ' ', warn = ' ', info = ' ' },
      diagnostics_color = {
        error = { fg = colors.red },
        warn = { fg = colors.yellow },
        info = { fg = colors.cyan },
      },
    }

    -- Mid section separator
    ins_left {
      function()
        return '%='
      end,
    }

    -- LSP server name
    ins_left {
      function()
        local msg = 'No Active Lsp'
        local buf_ft = vim.api.nvim_get_option_value('filetype', { buf = 0 })
        local clients = vim.lsp.get_clients()
        if next(clients) == nil then
          return msg
        end
        for _, client in ipairs(clients) do
          local filetypes = client.config.filetypes
          if filetypes and vim.fn.index(filetypes, buf_ft) ~= -1 then
            return client.name
          end
        end
        return msg
      end,
      icon = ' LSP:',
      color = { fg = '#ffffff', gui = 'bold' },
    }

    -- Right section components
    ins_right {
      'o:encoding',
      fmt = string.upper,
      cond = conditions.hide_in_width,
      color = { fg = colors.green, gui = 'bold' },
    }

    ins_right {
      'fileformat',
      --fmt = string.upper,
      icons_enabled = true,
      color = { fg = colors.springBlue, gui = 'bold' },
      --symbols = { unix = '󰣇'},
    }

    ins_right {
      'filetype',
      fmt = string.lower,
      icons_enabled = true,
      color = { fg = colors.fujiWhite, gui = 'bold' },
    }

    ins_right {
      'branch',
      icon = '',
      color = { fg = colors.violet, gui = 'bold' },
    }

    ins_right {
      'diff',
      symbols = { added = ' ', modified = '󰝤 ', removed = ' ' },
      diff_color = {
        added = { fg = colors.green },
        modified = { fg = colors.orange },
        removed = { fg = colors.red },
      },
      cond = conditions.hide_in_width,
    }

    ins_right {
      function()
        return '▊'
      end,
      color = { fg = colors.blue2 },
      padding = { left = 1 },
    }

    -- Initialize lualine
    lualine.setup(config)
  end,
}

