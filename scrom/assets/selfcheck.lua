--[[
selfcheck.lua: turns self-check placeholders into interactive questions.

In a chapter file, a placeholder looks like this:

    ::: {.selfcheck qid="01.07.Medium"}
    Optional note for the editor (ignored in the output).
    :::

The question itself lives in questions/chNN.yml (chNN is taken from the first two
digits of the qid). See README.md for the format of that file.

The filter also
  * gives "# Topic" divider slides a full-screen colour (meta: section-background),
  * gives slides that hold a self-check a light background and makes them
    scrollable (meta: check-background),
  * attaches assets/selfcheck.js and assets/scorm.js to the page.
]]

local banks = {}          -- cache: path -> table of questions (or false)
local doc_dir = "."
local warnings = 0

local TYPE_LABEL = { sc = "Single choice", mc = "Select all that apply", num = "Numeric answer" }

local function warn(msg)
  warnings = warnings + 1
  io.stderr:write("[selfcheck] WARNING: " .. msg .. "\n")
end

local function str(v)
  if v == nil then return nil end
  return pandoc.utils.stringify(v)
end

local function to_blocks(v)
  local t = pandoc.utils.type(v)
  if t == "Blocks" then return v end
  if t == "Inlines" then return pandoc.Blocks { pandoc.Plain(v) } end
  if v == nil then return pandoc.Blocks {} end
  return pandoc.Blocks { pandoc.Plain { pandoc.Str(str(v)) } }
end

local function to_inlines(v)
  local t = pandoc.utils.type(v)
  if t == "Inlines" then return v end
  if t == "Blocks" then return pandoc.utils.blocks_to_inlines(v, { pandoc.Space() }) end
  if v == nil then return pandoc.Inlines {} end
  return pandoc.Inlines { pandoc.Str(str(v)) }
end

local function is_true(v)
  if v == nil then return false end
  if type(v) == "boolean" then return v end
  local s = str(v):lower()
  return s == "true" or s == "yes"
end

-- Read a YAML file through pandoc, so that all text is parsed as Markdown
-- (bold, `code`, $math$, tables in block scalars, ...).
local function load_bank(path)
  if banks[path] ~= nil then return banks[path] end
  local f = io.open(path, "r")
  if not f then
    banks[path] = false
    return false
  end
  local txt = f:read("a")
  f:close()
  local ok, parsed = pcall(pandoc.read, "---\n" .. txt .. "\n---\n", "markdown")
  if not ok then
    warn("could not parse " .. path .. ": " .. tostring(parsed))
    banks[path] = false
    return false
  end
  banks[path] = parsed.meta
  return parsed.meta
end

local function missing_box(qid, why)
  return pandoc.Div(
    { pandoc.Para { pandoc.Strong { pandoc.Str("Self-check " .. qid) }, pandoc.Str(": "), pandoc.Str(why) } },
    pandoc.Attr("", { "sc-missing" })
  )
end

local function build_card(qid, q)
  local qtype = (str(q.type) or "sc"):lower()
  if not TYPE_LABEL[qtype] then
    warn(qid .. ": unknown type '" .. qtype .. "' (use sc, mc or num)")
    return missing_box(qid, "unknown question type '" .. qtype .. "'.")
  end
  local difficulty = qid:match("%.(%a+)$") or ""

  local attrs = { ["data-qid"] = qid, ["data-type"] = qtype }
  if q.title then attrs["data-title"] = str(q.title) end

  local content = pandoc.Blocks {}

  -- header line: badge + type + difficulty
  content:insert(pandoc.Div({ pandoc.Plain {
    pandoc.Span({ pandoc.Str("Self-check") }, pandoc.Attr("", { "sc-badge" })),
    pandoc.Span({ pandoc.Str(TYPE_LABEL[qtype]) }, pandoc.Attr("", { "sc-meta" })),
    pandoc.Span({ pandoc.Str(difficulty) }, pandoc.Attr("", { "sc-level", "sc-level-" .. difficulty:lower() })),
  } }, pandoc.Attr("", { "sc-head" })))

  if q.question == nil then warn(qid .. ": missing 'question'") end
  content:insert(pandoc.Div(to_blocks(q.question), pandoc.Attr("", { "sc-stem" })))

  if qtype == "num" then
    if q.answer == nil then
      warn(qid .. ": numeric question needs 'answer'")
      return missing_box(qid, "numeric question without an answer.")
    end
    local num_attrs = {
      ["data-answer"] = str(q.answer),
      ["data-tolerance"] = str(q.tolerance) or "0",
    }
    if q.unit then num_attrs["data-unit"] = str(q.unit) end
    content:insert(pandoc.Div({}, pandoc.Attr("", { "sc-num" }, num_attrs)))
  else
    local opts = q.options
    if opts == nil or #opts < 2 then
      warn(qid .. ": needs at least two 'options'")
      return missing_box(qid, "fewer than two options.")
    end
    local n_correct = 0
    local items = pandoc.Blocks {}
    for _, o in ipairs(opts) do
      local text, correct
      if pandoc.utils.type(o) == "table" then
        text, correct = o.text, is_true(o.correct)
      else
        text, correct = o, false
      end
      if correct then n_correct = n_correct + 1 end
      items:insert(pandoc.Div({ pandoc.Plain(to_inlines(text)) },
        pandoc.Attr("", { "sc-opt" }, { ["data-correct"] = correct and "1" or "0" })))
    end
    if qtype == "sc" and n_correct ~= 1 then
      warn(qid .. ": single-choice question has " .. n_correct .. " correct options (needs exactly 1)")
    elseif qtype == "mc" and n_correct < 1 then
      warn(qid .. ": multiple-choice question has no correct option")
    end
    content:insert(pandoc.Div(items, pandoc.Attr("", { "sc-options" })))
  end

  if q.feedback == nil then warn(qid .. ": missing 'feedback'") end
  content:insert(pandoc.Div(to_blocks(q.feedback), pandoc.Attr("", { "sc-feedback" })))

  return pandoc.Div(content, pandoc.Attr("sc-" .. qid:gsub("%.", "-"), { "sc-card" }, attrs))
end

local function render_placeholder(div, meta)
  local qid = div.attributes["qid"]
  if not qid or qid == "" then
    warn("selfcheck placeholder without qid")
    return missing_box("?", "placeholder without a qid.")
  end
  local file = meta["selfcheck-questions"] and str(meta["selfcheck-questions"])
      or ("questions/ch" .. qid:sub(1, 2) .. ".yml")
  local path = pandoc.path.join({ doc_dir, file })
  local bank = load_bank(path)
  if not bank then
    warn("question file not found: " .. path)
    return missing_box(qid, "question file " .. file .. " not found.")
  end
  local q = bank[qid]
  if q == nil then
    warn(qid .. " is not in " .. file)
    return missing_box(qid, "not found in " .. file .. ".")
  end
  return build_card(qid, q)
end

local function has_class(el, cls)
  return el.classes ~= nil and el.classes:includes(cls)
end

function Pandoc(doc)
  if quarto and quarto.doc and quarto.doc.input_file then
    doc_dir = pandoc.path.directory(quarto.doc.input_file)
  end
  local meta = doc.meta
  local section_bg = meta["section-background"] and str(meta["section-background"])
  local check_bg = meta["check-background"] and str(meta["check-background"])

  local blocks = doc.blocks
  local last_slide_header = nil
  local n_cards = 0

  for i, b in ipairs(blocks) do
    if b.t == "Header" then
      if b.level == 1 then
        if section_bg and not b.attributes["background-color"] then
          b.attributes["background-color"] = section_bg
        end
        b.classes:insert("section-slide")
      end
      if b.level <= 2 then last_slide_header = b end
    elseif b.t == "HorizontalRule" then
      last_slide_header = nil
    elseif b.t == "Div" and has_class(b, "selfcheck") then
      blocks[i] = render_placeholder(b, meta)
      n_cards = n_cards + 1
      if last_slide_header and not has_class(last_slide_header, "check-slide") then
        last_slide_header.classes:insert("check-slide")
        last_slide_header.classes:insert("scrollable")
        if check_bg and not last_slide_header.attributes["background-color"] then
          last_slide_header.attributes["background-color"] = check_bg
        end
      end
    end
  end

  if quarto and quarto.doc and quarto.doc.is_format("html:js") then
    quarto.doc.add_html_dependency({
      name = "qrm-selfcheck",
      version = "1.0.0",
      scripts = {
        { path = quarto.utils.resolve_path("scorm.js"), afterBody = true },
        { path = quarto.utils.resolve_path("selfcheck.js"), afterBody = true },
      },
    })
  end

  if warnings > 0 then
    io.stderr:write("[selfcheck] " .. warnings .. " warning(s); " .. n_cards .. " question(s) inserted\n")
  end
  doc.blocks = blocks
  return doc
end
