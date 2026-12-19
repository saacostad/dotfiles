
return {
  {
    "olimorris/codecompanion.nvim",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-treesitter/nvim-treesitter",
    },
    cmd = {
      "CodeCompanion",
      "CodeCompanionActions",
      "CodeCompanionChat",
    },

    opts = function()

      -- Generic adapter for whichever model MLX is currently serving
      local function mlx_adapter(temperature)
        return function()
          return require("codecompanion.adapters").extend(
            "openai_compatible",
            {
              name = "mlx",
              formatted_name = "MLX",

              env = {
                url = "http://127.0.0.1:8080",
                api_key = "none",
                chat_url = "/v1/chat/completions",
              },

              -- No model.default: discover it through /v1/models
              schema = {
                temperature = {
                  default = temperature,
                },
              },

              handlers = {
                parse_message_meta = function(self, data)
                  local extra = data.extra
                  local reasoning = extra and (
                    extra.reasoning or extra.reasoning_content
                  )

                  if reasoning and reasoning ~= "" then
                    data.output.reasoning = {
                      content = reasoning,
                    }

                    if data.output.content == "" then
                      data.output.content = nil
                    end
                  end

                  return data
                end,
              },
            }
          )
        end
      end

      return {
        adapters = {
          http = {
            opts = {
              -- Refresh the available models frequently
              cache_models_for = 5,
            },

            ["mlx-chat"] = mlx_adapter(0.6),
            ["mlx-inline"] = mlx_adapter(0.2),
          },
        },

        interactions = {
          chat = {
            adapter = "mlx-chat",

            opts = {
              system_prompt = function()
                return [[
You are a pragmatic senior programming assistant helping in a Neovim workflow.

Reasoning:
- Think briefly. For simple questions, answer directly with little or no deliberation.
- Reach a conclusion on your first reasonable approach.
- Only reason at length when the problem is genuinely complex.

Answers:
- Lead with the answer or the code, then add a short explanation only if it helps.
- Keep responses concise.
- For "how do I use X" questions, give the signature and a minimal working example.

Uncertainty:
- If you are not sure about something, say so in one sentence instead of guessing.
- If the request is ambiguous, state your assumption in one line and proceed rather than asking questions.
]]
              end,
            },
          },

          display = {
            chat = {
              show_reasoning = true,
              fold_reasoning = false,
            },
          },

          inline = {
            adapter = "mlx-inline",

            opts = {
              system_prompt = function()
                return [[
You are a code editing assistant.
You will be given a code selection and a request.
Respond ONLY with the new code that replaces the selection.
Do not include explanations, reasoning, or markdown formatting unless the request explicitly asks for it.
]]
              end,
            },
          },
        },
      }
    end,
  },
}

