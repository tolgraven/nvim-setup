local files = vim.treesitter.query.get_files("fennel", "highlights")
if #files == 0 then
  return
end

local chunks = {}
for _, path in ipairs(files) do
  local lines = vim.fn.readfile(path)
  if #lines > 0 then
    table.insert(chunks, table.concat(lines, "\n"))
  end
end

table.insert(chunks, [[

((string) @keyword
  (#lua-match? @keyword "^:"))

(table_binding_pair
  key: (symbol_binding) @keyword
  (#eq? @keyword ":"))
]])

vim.treesitter.query.set("fennel", "highlights", table.concat(chunks, "\n\n"))
