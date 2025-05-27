local db = require("db")
local util = require("util")

local function run(args)
  local opts = util.parse_kv_args(args)
  local limit = tonumber(opts.limit) or 20
  if limit > 200 then
    limit = 200
  end

  local pg, conn_err = db.connect()
  if not pg then
    io.stderr:write("Database connection failed: " .. conn_err .. "\n")
    os.exit(1)
  end

  local where_clause = ""
  if opts.scholar and opts.scholar ~= "" then
    where_clause = "WHERE scholar_id = " .. db.quote(pg, opts.scholar)
  end

  local sql = string.format(
    "SELECT id, scholar_id, event_type, note, source, staff_owner, occurred_at FROM engagement_events %s ORDER BY occurred_at DESC LIMIT %d",
    where_clause,
    limit
  )

  local rows, query_err = pg:query(sql)
  pg:disconnect()

  if query_err then
    io.stderr:write("Query failed: " .. query_err .. "\n")
    os.exit(1)
  end

  util.print_rows(rows)
end

return run
