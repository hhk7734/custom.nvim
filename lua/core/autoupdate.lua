local dir = vim.fn.stdpath("config")
local interval = 6 * 60 * 60
local stamp = vim.fn.stdpath("state") .. "/custom-nvim-autoupdate"

local function due()
  local f = io.open(stamp, "r")
  local last = f and tonumber(f:read("*l")) or 0
  if f then
    f:close()
  end
  return os.time() - last >= interval
end

local function mark()
  vim.fn.mkdir(vim.fn.fnamemodify(stamp, ":h"), "p")
  local f = io.open(stamp, "w")
  if f then
    f:write(os.time())
    f:close()
  end
end

local function git(args, on_done)
  vim.system(vim.list_extend({ "git", "-C", dir }, args), {
    text = true,
    timeout = 30000,
    env = {
      GIT_TERMINAL_PROMPT = "0",
      GIT_SSH_COMMAND = "ssh -o BatchMode=yes -o ConnectTimeout=10",
    },
  }, function(res)
    vim.schedule(function()
      on_done(res.code == 0, vim.trim(res.stdout or ""))
    end)
  end)
end

local function notify(msg, level)
  vim.notify(msg, level or vim.log.levels.INFO, { title = "custom.nvim" })
end

local function update()
  if not due() then
    return
  end
  git({ "symbolic-ref", "--short", "HEAD" }, function(ok, branch)
    if not ok or branch ~= "main" then
      return
    end
    git({ "status", "--porcelain", "--untracked-files=no" }, function(ok2, dirty)
      if not ok2 or dirty ~= "" then
        return
      end
      mark()
      git({ "rev-parse", "HEAD" }, function(_, before)
        git({ "pull", "--ff-only", "--quiet" }, function(ok3)
          if not ok3 then
            return
          end
          git({ "rev-parse", "HEAD" }, function(_, after)
            if before == after then
              return
            end
            git({ "diff", "--name-only", before, after }, function(_, files)
              if vim.tbl_contains(vim.split(files, "\n"), "lazy-lock.json") then
                require("lazy").restore({ show = false })
              end
              notify(("Updated %s..%s. Restart Neovim to apply."):format(before:sub(1, 7), after:sub(1, 7)))
            end)
          end)
        end)
      end)
    end)
  end)
end

vim.api.nvim_create_autocmd("UIEnter", {
  once = true,
  callback = function()
    vim.defer_fn(update, 1000)
  end,
})
