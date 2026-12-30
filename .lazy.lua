local root = assert(vim.fs.root(vim.fn.getcwd(), ".lazy.lua"))
local excluded = { "bin/", "tools/", "cfgs/injectcode/", "plugins/" }

local function can_format(bufnr)
  local path = vim.fs.relpath(root, vim.api.nvim_buf_get_name(bufnr))
  if not path then
    return true
  end
  for _, dir in ipairs(excluded) do
    if vim.startswith(path, dir) then
      return false
    end
  end
  return true
end

---@type LazySpec
return {
  {
    "AstroNvim/astrocore",
    ---@type AstroCoreOpts
    opts = {
      autocmds = {
        android_killer_preserve_eol = {
          {
            event = { "BufReadPost", "BufNewFile" },
            callback = function(event)
              if not can_format(event.buf) then
                vim.bo[event.buf].fixendofline = false
              end
            end,
          },
        },
      },
      options = {
        opt = {
          fileencodings = "ucs-bom,gbk,gb18030,latin1",
        },
      },
    },
  },
  {
    "AstroNvim/astrolsp",
    ---@type AstroLSPOpts
    opts = {
      formatting = {
        format_on_save = { filter = can_format },
      },
    },
  },
}
