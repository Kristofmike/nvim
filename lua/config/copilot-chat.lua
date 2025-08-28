require("CopilotChat").setup({
  debug = false, -- Enable debugging
  
  -- Chat window settings
  window = {
    layout = 'vertical', -- 'vertical', 'horizontal', 'float', 'replace'
    width = 0.4, -- fractional width of parent, or absolute width in columns when > 1
    height = 0.5, -- fractional height of parent, or absolute height in rows when > 1
    -- Options below only apply to floating windows
    relative = 'editor', -- 'editor', 'win', 'cursor', 'mouse'
    border = 'single', -- 'none', single', 'double', 'rounded', 'solid', 'shadow'
    row = nil, -- row position of the window, default is centered
    col = nil, -- column position of the window, default is centered
    title = 'Copilot Chat', -- title of chat window
    footer = nil, -- footer of chat window
    zindex = 1, -- determines if window is on top or below other floating windows
  },

  -- Chat settings
  question_header = '## User ', -- Header to use for user questions
  answer_header = '## Copilot ', -- Header to use for AI answers
  error_header = '## Error ', -- Header to use for errors
  separator = '---', -- Separator to use in chat

  -- Prompts
  prompts = {
    Explain = {
      prompt = '/COPILOT_EXPLAIN Write an explanation for the active selection as paragraphs of text.',
    },
    Review = {
      prompt = '/COPILOT_REVIEW Review the selected code.',
      callback = function(response, source)
        -- see config.lua for implementation
      end,
    },
    Fix = {
      prompt = '/COPILOT_GENERATE There is a problem in this code. Rewrite the code to show it with the bug fixed.',
    },
    Optimize = {
      prompt = '/COPILOT_GENERATE Optimize the selected code to improve performance and readablilty.',
    },
    Docs = {
      prompt = '/COPILOT_GENERATE Please add documentation comment for the selection.',
    },
    Tests = {
      prompt = '/COPILOT_GENERATE Please generate tests for my code.',
    },
    FixDiagnostic = {
      prompt = 'Please assist with the following diagnostic issue in file:',
      selection = require('CopilotChat.select').diagnostics,
    },
    Commit = {
      prompt = 'Write commit message for the change with commitizen convention. Make sure the title has maximum 50 characters and message is wrapped at 72 characters. Wrap the whole message in code block with language gitcommit.',
      selection = require('CopilotChat.select').gitdiff,
    },
    CommitStaged = {
      prompt = 'Write commit message for the change with commitizen convention. Make sure the title has maximum 50 characters and message is wrapped at 72 characters. Wrap the whole message in code block with language gitcommit.',
      selection = function(source)
        return require('CopilotChat.select').gitdiff(source, true)
      end,
    },
  },
})

-- Keymaps
local chat = require("CopilotChat")
local select = require("CopilotChat.select")

-- Quick chat with Copilot
vim.keymap.set({'n', 'v'}, '<leader>cc', function()
  local input = vim.fn.input("Quick Chat: ")
  if input ~= "" then
    chat.ask(input, { selection = select.buffer })
  end
end, { desc = "CopilotChat - Quick chat" })

-- Open chat window
vim.keymap.set('n', '<leader>co', '<cmd>CopilotChatOpen<cr>', { desc = "CopilotChat - Open chat window" })
vim.keymap.set('n', '<leader>cq', '<cmd>CopilotChatClose<cr>', { desc = "CopilotChat - Close chat window" })
vim.keymap.set('n', '<leader>ct', '<cmd>CopilotChatToggle<cr>', { desc = "CopilotChat - Toggle chat window" })

-- Reset chat
vim.keymap.set('n', '<leader>cr', '<cmd>CopilotChatReset<cr>', { desc = "CopilotChat - Reset chat history" })

-- Select actions
vim.keymap.set({'n', 'v'}, '<leader>ca', '<cmd>CopilotChatActions<cr>', { desc = "CopilotChat - Show actions" })

-- Code-related commands
vim.keymap.set('v', '<leader>ce', '<cmd>CopilotChatExplain<cr>', { desc = "CopilotChat - Explain code" })
vim.keymap.set('v', '<leader>cv', '<cmd>CopilotChatReview<cr>', { desc = "CopilotChat - Review code" })
vim.keymap.set('v', '<leader>cf', '<cmd>CopilotChatFix<cr>', { desc = "CopilotChat - Fix code" })
vim.keymap.set('v', '<leader>cp', '<cmd>CopilotChatOptimize<cr>', { desc = "CopilotChat - Optimize code" })
vim.keymap.set('v', '<leader>cd', '<cmd>CopilotChatDocs<cr>', { desc = "CopilotChat - Add docs" })
vim.keymap.set('v', '<leader>cs', '<cmd>CopilotChatTests<cr>', { desc = "CopilotChat - Generate tests" })

-- Git commands  
vim.keymap.set('n', '<leader>cm', '<cmd>CopilotChatCommit<cr>', { desc = "CopilotChat - Generate commit message" })
vim.keymap.set('n', '<leader>cM', '<cmd>CopilotChatCommitStaged<cr>', { desc = "CopilotChat - Generate commit message for staged" })

-- Diagnostic help
vim.keymap.set('n', '<leader>cD', '<cmd>CopilotChatFixDiagnostic<cr>', { desc = "CopilotChat - Fix diagnostic" })

-- Custom buffer for CopilotChat
vim.api.nvim_create_autocmd('BufEnter', {
  pattern = 'copilot-*',
  callback = function()
    vim.opt_local.relativenumber = false
    vim.opt_local.number = false
  end,
})
