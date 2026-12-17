-- :NeetCode — work through the NeetCode 150 (or Blind 75) inside leetcode.nvim.
--
-- leetcode.nvim's own `:Leet list` shows every LeetCode problem and can only
-- filter by difficulty or solved status. This adds a topic-by-topic view of
-- NeetCode's lists on top of it:
--
--   :NeetCode           NeetCode 150
--   :NeetCode blind75   Blind 75
--
-- It first asks for a topic ("Arrays & Hashing  3/9 solved", ...), then opens
-- leetcode.nvim's normal question picker with just that topic's problems, so
-- solved markers, difficulty colours and opening a problem all work as usual.
--
-- The problem list itself lives in problems.lua, generated from NeetCode's
-- published data by scripts/gen_neetcode_list.py.

local M = {}

-- The lists you can pass to :NeetCode, keyed by the argument name.
-- `field` is the flag in problems.lua that marks membership.
local LISTS = {
  ["150"] = { label = "NeetCode 150", field = "neetcode150" },
  blind75 = { label = "Blind 75", field = "blind75" },
}
local DEFAULT_LIST = "150"

-- leetcode.nvim only knows who you are (and which problems you've solved)
-- after it has started and signed in, which happens when you run :Leet.
local function leetcode_signed_in()
  local ok, config = pcall(require, "leetcode.config")
  return ok and config.auth ~= nil and config.auth.is_signed_in == true
end

-- Problems in the chosen list, grouped by topic. Topics and problems keep
-- NeetCode's order (problems.lua is already in that order).
--
-- Returns a list of { name = "Arrays & Hashing", slugs = { "contains-duplicate", ... } }.
local function topics_for(list)
  local topics, by_name = {}, {}
  for _, p in ipairs(require("neetcode.problems")) do
    if p[list.field] then
      local topic = by_name[p.pattern]
      if not topic then
        topic = { name = p.pattern, slugs = {} }
        by_name[p.pattern] = topic
        table.insert(topics, topic)
      end
      table.insert(topic.slugs, p.slug)
    end
  end
  return topics
end

-- Turn our slugs into leetcode.nvim's own problem records (from its local
-- cache), which carry your solved status and everything its picker needs.
local function to_questions(slugs, by_slug)
  local questions = {}
  for _, slug in ipairs(slugs) do
    local q = by_slug[slug]
    if q then
      table.insert(questions, q)
    else
      -- Only happens if LeetCode renames a problem; `:Leet cache update`
      -- or regenerating problems.lua usually fixes it.
      vim.notify("NeetCode: `" .. slug .. "` isn't in leetcode.nvim's problem cache", vim.log.levels.WARN)
    end
  end
  return questions
end

local function count_solved(questions)
  local n = 0
  for _, q in ipairs(questions) do
    if q.status == "ac" then
      n = n + 1
    end
  end
  return n
end

---@param list_name? string "150" (default) or "blind75"
function M.open(list_name)
  list_name = list_name or DEFAULT_LIST
  local list = LISTS[list_name]
  if not list then
    vim.notify(
      ("NeetCode: unknown list `%s`. Try: %s"):format(list_name, table.concat(vim.tbl_keys(LISTS), ", ")),
      vim.log.levels.ERROR
    )
    return
  end

  if not leetcode_signed_in() then
    vim.notify("NeetCode: start leetcode.nvim first with :Leet, then run :NeetCode again", vim.log.levels.WARN)
    return
  end

  -- Index leetcode.nvim's cached problem list by slug for quick lookups.
  local by_slug = {}
  for _, q in ipairs(require("leetcode.cache.problemlist").get()) do
    by_slug[q.title_slug] = q
  end

  -- One menu entry per topic, plus "All topics" at the top.
  local choices = {}
  local all = {}
  for _, topic in ipairs(topics_for(list)) do
    local questions = to_questions(topic.slugs, by_slug)
    vim.list_extend(all, questions)
    table.insert(choices, { name = topic.name, questions = questions })
  end
  table.insert(choices, 1, { name = "All topics", questions = all })

  vim.ui.select(choices, {
    prompt = list.label,
    format_item = function(choice)
      return ("%-26s %3d/%-3d solved"):format(choice.name, count_solved(choice.questions), #choice.questions)
    end,
  }, function(choice)
    if not choice then
      return -- menu cancelled
    end
    -- Hand the topic's problems to leetcode.nvim's normal question picker.
    -- `{}` = no extra difficulty/status filters.
    require("leetcode.picker").question(choice.questions, {})
  end)
end

function M.setup()
  vim.api.nvim_create_user_command("NeetCode", function(opts)
    M.open(opts.args ~= "" and opts.args or nil)
  end, {
    nargs = "?",
    complete = function()
      return vim.tbl_keys(LISTS)
    end,
    desc = "Browse NeetCode 150 / Blind 75 problems in leetcode.nvim",
  })
end

return M
