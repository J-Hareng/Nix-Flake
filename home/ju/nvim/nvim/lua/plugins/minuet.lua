return {
  {
    "milanglacier/minuet-ai.nvim",
    config = function()
      require("minuet").setup({
        provider = "openai_fim_compatible",
        notify = "debug",
        n_completions = 1,
        context_window = 512,
        add_single_line_entry = true,
        after_cursor_filter_length = 15,

        provider_options = {
          openai_fim_compatible = {
            api_key = "TERM",
            name = "Ollama",
            end_point = "http://localhost:11434/v1/completions",
            model = "coder:3b",
            optional = {
              max_tokens = 32,
              top_p = 0.9,
              stop = { "\n", "\r" },
            },
          },
        },

        virtualtext = {
          auto_trigger_ft = { "*" },
          keymap = {
            accept = "<S-Tab>",
            next = "<M-]>",
            prev = "<M-[>",
            dismiss = "<C-]>",
          },
        },
      })
    end,
  },
}
-- return {
--   {
--     "milanglacier/minuet-ai.nvim",
--     config = function()
--       require("minuet").setup({
--         provider = "openai_fim_compatible",
--         notify = "debug",
--         n_completions = 1,
--         context_window = 512,
--         provider_options = {
--           openai_fim_compatible = {
--             api_key = "TERM",
--             name = "Ollama",
--             end_point = "http://localhost:11434/v1/completions",
--             model = "qwen2.5-coder:1.5b",
--             optional = { max_tokens = 32, top_p = 0.9, stop = { "\n", "\r" } },
--           },
--         },
--         after_cursor_filter_length = 1,
--         virtualtext = {
--           auto_trigger_ft = { "*" },
--           keymap = {
--             accept = "<S-Tab>",
--             next = "<M-]>",
--             prev = "<M-[>",
--             dismiss = "<C-]>",
--           },
--         },
--       })
--     end,
--   },
-- }
