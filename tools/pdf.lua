-- Pandoc Lua filter: turns one module's manual folder (README.md + NN-*.md,
-- concatenated by build_manual.py with a marker comment before each file)
-- into a single document suitable for Typst/PDF.
--
--  * Every heading gets an id prefixed with its file's name
--    ("04-tempo-and-sync--master-clock"), computed the way GitHub computes
--    anchors, so links such as "04-tempo-and-sync.md#master-clock" and "#jacks"
--    land in the right chapter even when two chapters share a heading name.
--  * A link that can't be resolved inside the PDF (README.md, a missing
--    anchor) becomes the page's GitHub URL instead of failing the build.
--  * Links that leave the manual folder become absolute GitHub URLs, because
--    the PDF travels without the repo.
--  * README.md's title and its table-of-contents list are dropped (the PDF has
--    its own cover and outline); the rest of README becomes the cover intro.
--  * GitHub alerts (> [!NOTE] etc.) become #callout(...) blocks styled by
--    template.typ.
--  * Image paths become root-relative ("/docs/251e/img/x.svg") so Typst can
--    find them when compiled with the repository as its root.

local module_dir   -- e.g. "docs/251e"
local repo_blob    -- e.g. "https://github.com/owner/repo/blob/main/"

local function normalize(path)
  local out = {}
  for part in path:gmatch("[^/]+") do
    if part == ".." then
      if #out > 0 then table.remove(out) end
    elseif part ~= "." then
      table.insert(out, part)
    end
  end
  return table.concat(out, "/")
end

local function is_external(target)
  return target:match("^%a[%w+.-]*:") ~= nil
end

local function stem_of(file)
  return (file:gsub("%.md$", ""))
end

-- GitHub-style anchor: lower case, punctuation dropped, spaces to hyphens.
local function slug(inlines)
  local text = pandoc.utils.stringify(inlines):lower()
  text = text:gsub("[^%w%s_%-]", ""):gsub("%s", "-")
  return text
end

local ALERT_KINDS = { note = true, tip = true, important = true,
                      warning = true, caution = true }

-- Is this list only a table of contents (every item starts with a link to a .md page)?
local function is_toc_list(block)
  if block.t ~= "BulletList" and block.t ~= "OrderedList" then return false end
  for _, item in ipairs(block.content) do
    local first = item[1]
    if not first or (first.t ~= "Plain" and first.t ~= "Para") then return false end
    local found = false
    for _, inl in ipairs(first.content) do
      if inl.t == "Link" then
        found = inl.target:match("%.md") ~= nil
        break
      end
    end
    if not found then return false end
  end
  return true
end

local function is_contents_heading(block)
  if block.t ~= "Header" then return false end
  local text = pandoc.utils.stringify(block):lower()
  return text == "contents" or text == "table of contents" or text == "chapters"
end

local function marker_name(block)
  return block.t == "RawBlock" and block.format == "html"
    and block.text:match("^<!%-%- manual%-file: (.-) %-%->%s*$")
end

function Pandoc(doc)
  module_dir = pandoc.utils.stringify(doc.meta.module_dir or "")
  repo_blob = pandoc.utils.stringify(doc.meta.repo_blob or "")

  -- 1. Split the document back into its files.
  local segments = {}       -- { file = "02-x.md", blocks = {...} }
  local intro = {}
  local current = nil
  for _, block in ipairs(doc.blocks) do
    local name = marker_name(block)
    if name then
      current = { file = name, blocks = {} }
      if name ~= "README.md" then table.insert(segments, current) end
    elseif current and current.file == "README.md" then
      if block.t == "Header" and block.level == 1 then
        if not doc.meta.title then doc.meta.title = pandoc.MetaInlines(block.content) end
      elseif not is_toc_list(block) and not is_contents_heading(block)
          and not pandoc.utils.stringify(block):match("^Applies to firmware") then
        table.insert(intro, block)
      end
    elseif current then
      table.insert(current.blocks, block)
    end
  end

  -- 2. Give every heading a file-prefixed id; remember each file's first heading.
  local ids = {}            -- set of all ids in the PDF
  local first_id = {}       -- file -> id of its first heading
  for _, seg in ipairs(segments) do
    local stem, seen = stem_of(seg.file), {}
    seg.blocks = pandoc.Blocks(seg.blocks):walk({
      Header = function(h)
        local base = slug(h.content)
        local n = seen[base] or 0
        seen[base] = n + 1
        local id = stem .. "--" .. (n == 0 and base or (base .. "-" .. n))
        h.identifier = id
        ids[id] = true
        if not first_id[seg.file] then first_id[seg.file] = id end
        return h
      end,
    })
  end

  local function github(path, frag)
    return repo_blob .. normalize(module_dir .. "/" .. path) .. frag
  end

  local function rewrite(target, this_file)
    if is_external(target) then return target end
    local path, frag = target:match("^([^#]*)(#?.*)$")
    local anchor = frag:sub(2)
    if path == "" then                       -- same-file anchor
      local id = stem_of(this_file) .. "--" .. anchor
      if ids[id] then return "#" .. id end
      io.stderr:write("pdf.lua: no heading #" .. anchor .. " in " .. this_file .. "\n")
      return github(this_file, frag)
    end
    if not path:find("/") and path:match("%.md$") and first_id[path] then
      if anchor == "" then return "#" .. first_id[path] end
      local id = stem_of(path) .. "--" .. anchor
      if ids[id] then return "#" .. id end
      io.stderr:write("pdf.lua: no heading #" .. anchor .. " in " .. path .. " (linked from " .. this_file .. ")\n")
    end
    return github(path, frag)                 -- README, other folders, missing anchors
  end

  -- 3. Rewrite links, images and alerts file by file.
  local body = {}
  local function filters(this_file)
    return {
      Link = function(link)
        link.target = rewrite(link.target, this_file)
        return link
      end,
      Image = function(img)
        if not is_external(img.src) then
          img.src = "/" .. normalize(module_dir .. "/" .. img.src)
        end
        return img
      end,
      Div = function(div)
        local kind = div.classes[1]
        if not ALERT_KINDS[kind] then return nil end
        local out = { pandoc.RawBlock("typst", '#callout("' .. kind .. '")[') }
        for _, b in ipairs(div.content) do
          if not (b.t == "Div" and b.classes[1] == "title") then table.insert(out, b) end
        end
        table.insert(out, pandoc.RawBlock("typst", "]"))
        return out
      end,
    }
  end
  for _, seg in ipairs(segments) do
    for _, b in ipairs(pandoc.Blocks(seg.blocks):walk(filters(seg.file))) do
      table.insert(body, b)
    end
  end
  if #intro > 0 then
    doc.meta.intro = pandoc.MetaBlocks(pandoc.Blocks(intro):walk(filters("README.md")))
  end

  doc.blocks = body
  return doc
end
