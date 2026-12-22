---@brief
---
--- https://github.com/vuejs/language-tools/tree/master/packages/language-server
---
--- The official language server for Vue
---
--- It can be installed via npm:
--- ```sh
--- npm install -g @vue/language-server
--- ```
---
--- The language server only supports Vue 3 projects by default.
--- For Vue 2 projects, [additional configuration](https://github.com/vuejs/language-tools/blob/master/extensions/vscode/README.md?plain=1#L19) are required.
---
--- The Vue language server works in "hybrid mode" that exclusively manages the CSS/HTML sections.
--- You need the `vtsls` server with the `@vue/typescript-plugin` plugin to support TypeScript in `.vue` files.
--- See `vtsls` section and https://github.com/vuejs/language-tools/wiki/Neovim for more information.
---
--- NOTE: Since v3.0.0, the Vue Language Server [no longer supports takeover mode](https://github.com/vuejs/language-tools/pull/5248).

local function get_tsdk_path(root_dir)
  local bufname = vim.api.nvim_buf_get_name(0)
  if bufname and bufname ~= '' then
    local buf_dir = vim.fs.dirname(bufname)
    local found = vim.fs.find('node_modules/typescript/lib', { path = buf_dir, upward = true })[1]
    if found and vim.uv.fs_stat(found) then
      return found
    end
  end

  if root_dir then
    local candidate_dirs = { root_dir, vim.fs.joinpath(root_dir, 'frontend') }
    for _, dir in ipairs(candidate_dirs) do
      local local_ts = vim.fs.joinpath(dir, 'node_modules', 'typescript', 'lib')
      if vim.uv.fs_stat(local_ts) then
        return local_ts
      end
    end
  end

  local pnpm_ts = vim.fn.glob(vim.fn.expand('~/.local/share/pnpm/global/**/typescript@5*/node_modules/typescript/lib'), true, true)
  if #pnpm_ts > 0 then
    return pnpm_ts[1]
  end

  return nil
end

---@type vim.lsp.Config
return {
  cmd = function(dispatchers, config)
    local cmd = 'vue-language-server'
    local root_dir = (config or {}).root_dir
    if root_dir then
      local local_cmd = vim.fs.joinpath(root_dir, 'node_modules/.bin', cmd)
      if vim.fn.executable(local_cmd) == 1 then
        cmd = local_cmd
      end
    end
    if vim.fn.executable(cmd) == 0 then
      local pnpm_cmd = vim.fn.expand('~/.local/share/pnpm/bin/vue-language-server')
      if vim.fn.executable(pnpm_cmd) == 1 then
        cmd = pnpm_cmd
      end
    end

    local args = { cmd, '--stdio' }
    local tsdk = get_tsdk_path(root_dir)
    if tsdk then
      table.insert(args, '--tsdk=' .. tsdk)
    end
    return vim.lsp.rpc.start(args, dispatchers)
  end,
  filetypes = { 'vue' },
  root_markers = { 'package.json' },
  on_init = function(client)
    local retries = 0

    ---@param _ lsp.ResponseError
    ---@param result any
    ---@param context lsp.HandlerContext
    local function typescriptHandler(_, result, context)
      local ts_client = vim.lsp.get_clients({ bufnr = context.bufnr, name = 'ts_ls' })[1]
          or vim.lsp.get_clients({ bufnr = context.bufnr, name = 'vtsls' })[1]
          or vim.lsp.get_clients({ bufnr = context.bufnr, name = 'typescript-tools' })[1]

      if not ts_client then
        -- there can sometimes be a short delay until `ts_ls`/`vtsls` are attached so we retry for a few times until it is ready
        if retries <= 10 then
          retries = retries + 1
          vim.defer_fn(function()
            typescriptHandler(_, result, context)
          end, 100)
        else
          vim.notify(
            'Could not find `ts_ls`, `vtsls`, or `typescript-tools` lsp client required by `vue_ls`.',
            vim.log.levels.ERROR
          )
        end
        return
      end

      local param = unpack(result)
      local id, command, payload = unpack(param)
      ts_client:exec_cmd({
        title = 'vue_request_forward', -- You can give title anything as it's used to represent a command in the UI, `:h Client:exec_cmd`
        command = 'typescript.tsserverRequest',
        arguments = {
          command,
          payload,
        },
      }, { bufnr = context.bufnr }, function(_, r)
        local response_data = { { id, r and r.body } }
        ---@diagnostic disable-next-line: param-type-mismatch
        client:notify('tsserver/response', response_data)
      end)
    end

    client.handlers['tsserver/request'] = typescriptHandler
  end,
}
