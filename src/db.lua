local pgmoon = require("pgmoon")
local config = require("config")

local function missing_env(db)
  local missing = {}
  if not db.host then table.insert(missing, "DB_HOST") end
  if not db.user then table.insert(missing, "DB_USER") end
  if not db.password then table.insert(missing, "DB_PASSWORD") end
  if not db.database then table.insert(missing, "DB_NAME") end
  return missing
end

local function connect()
  local db = config.db
  local missing = missing_env(db)
  if #missing > 0 then
    return nil, "Missing required env vars: " .. table.concat(missing, ", ")
  end

  if not db.schema or not db.schema:match("^[%w_]+$") then
    return nil, "Invalid DB_SCHEMA (use letters, numbers, underscore)"
  end

  local pg = pgmoon.new({
    host = db.host,
    port = db.port,
    user = db.user,
    password = db.password,
    database = db.database,
    ssl = db.sslmode ~= "disable" and "require" or nil
  })

  local ok, err = pg:connect()
  if not ok then
    return nil, err
  end

  local _, schema_err = pg:query("SET search_path TO " .. db.schema)
  if schema_err then
    pg:disconnect()
    return nil, schema_err
  end

  return pg
end

local function quote(pg, value)
  if value == nil or value == "" then
    return "NULL"
  end
  return pg:escape_literal(value)
end

return {
  connect = connect,
  quote = quote
}
