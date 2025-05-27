local db = require("db")
local util = require("util")

local function run(args)
  local opts = util.parse_kv_args(args)
  local days = tonumber(opts.days) or 30

  local pg, conn_err = db.connect()
  if not pg then
    io.stderr:write("Database connection failed: " .. conn_err .. "\n")
    os.exit(1)
  end

  local window_sql = string.format("NOW() - INTERVAL '%d days'", days)

  local total_sql = "SELECT COUNT(*) AS total, COUNT(DISTINCT scholar_id) AS scholars FROM engagement_events WHERE occurred_at >= " .. window_sql
  local total_rows, total_err = pg:query(total_sql)
  if total_err then
    pg:disconnect()
    io.stderr:write("Summary query failed: " .. total_err .. "\n")
    os.exit(1)
  end

  local by_type_sql = "SELECT event_type, COUNT(*) AS count FROM engagement_events WHERE occurred_at >= " .. window_sql .. " GROUP BY event_type ORDER BY count DESC"
  local type_rows, type_err = pg:query(by_type_sql)
  pg:disconnect()

  if type_err then
    io.stderr:write("Summary query failed: " .. type_err .. "\n")
    os.exit(1)
  end

  local totals = total_rows and total_rows[1] or {}
  print(string.format("Engagement summary (last %d days)", days))
  print(string.format("Total events: %s", totals.total or "0"))
  print(string.format("Active scholars: %s", totals.scholars or "0"))
  print("")
  print("By event type:")
  if not type_rows or #type_rows == 0 then
    print("No events found in this window.")
    return
  end

  for _, row in ipairs(type_rows) do
    print(string.format("- %s: %s", row.event_type or "(none)", row.count or "0"))
  end
end

return run
