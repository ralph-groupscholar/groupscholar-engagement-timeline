local db = require("db")
local util = require("util")
local validation = require("validation")

local function run(args)
  local opts = util.parse_kv_args(args)
  local payload = {
    scholar_id = opts.scholar,
    event_type = opts.type,
    note = opts.note,
    source = opts.source,
    staff_owner = opts.staff,
    occurred_at = opts["occurred-at"] or util.now_iso()
  }

  local ok, err = validation.validate_log(payload)
  if not ok then
    io.stderr:write(err .. "\n")
    os.exit(1)
  end

  local pg, conn_err = db.connect()
  if not pg then
    io.stderr:write("Database connection failed: " .. conn_err .. "\n")
    os.exit(1)
  end

  local sql = string.format(
    "INSERT INTO engagement_events (scholar_id, event_type, note, source, staff_owner, occurred_at) VALUES (%s, %s, %s, %s, %s, %s) RETURNING id",
    db.quote(pg, payload.scholar_id),
    db.quote(pg, payload.event_type),
    db.quote(pg, payload.note),
    db.quote(pg, payload.source),
    db.quote(pg, payload.staff_owner),
    db.quote(pg, payload.occurred_at)
  )

  local res, query_err = pg:query(sql)
  pg:disconnect()

  if query_err then
    io.stderr:write("Insert failed: " .. query_err .. "\n")
    os.exit(1)
  end

  local id = res and res[1] and res[1].id or "unknown"
  print("Logged engagement event: " .. id)
end

return run
