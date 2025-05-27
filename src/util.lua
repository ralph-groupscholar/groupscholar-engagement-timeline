local function parse_kv_args(args)
  local opts = {}
  local i = 1
  while i <= #args do
    local key = args[i]
    if key:sub(1, 2) == "--" then
      local name = key:sub(3)
      local value = args[i + 1]
      if value == nil or value:sub(1, 2) == "--" then
        opts[name] = true
        i = i + 1
      else
        opts[name] = value
        i = i + 2
      end
    else
      i = i + 1
    end
  end
  return opts
end

local function now_iso()
  return os.date("!%Y-%m-%dT%H:%M:%SZ")
end

local function print_rows(rows)
  if not rows or #rows == 0 then
    print("No engagement events found.")
    return
  end

  for _, row in ipairs(rows) do
    local occurred = row.occurred_at or ""
    local scholar = row.scholar_id or ""
    local event_type = row.event_type or ""
    local source = row.source or ""
    local staff = row.staff_owner or ""
    local note = row.note or ""

    print(string.format("%s | %s | %s | %s | %s | %s", occurred, scholar, event_type, source, staff, note))
  end
end

return {
  parse_kv_args = parse_kv_args,
  now_iso = now_iso,
  print_rows = print_rows
}
