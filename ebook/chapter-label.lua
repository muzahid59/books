-- Each chapter file opens with an "অধ্যায় N" paragraph before its "# heading".
-- Fold it into the heading so it doesn't land at the end of the previous chapter.
function Pandoc(doc)
  local out, label = {}, nil
  for _, b in ipairs(doc.blocks) do
    local text = pandoc.utils.stringify(b)
    if b.t == "Para" and text:match("^অধ্যায় [০-৯]+$") then
      label = text
    elseif b.t == "Header" and b.level == 1 and label then
      b.content = pandoc.List({pandoc.Str(label .. " — ")}) .. b.content
      label = nil
      table.insert(out, b)
    else
      table.insert(out, b)
    end
  end
  doc.blocks = out
  return doc
end
