local commands = {
  log = require("commands.log"),
  list = require("commands.list"),
  summary = require("commands.summary"),
  help = require("commands.help")
}

local function main(args)
  local cmd = args[1] or "help"
  if cmd == "--help" or cmd == "-h" then
    cmd = "help"
  end

  if not commands[cmd] then
    io.stderr:write("Unknown command: " .. tostring(cmd) .. "\n")
    commands.help()
    os.exit(1)
  end

  table.remove(args, 1)
  commands[cmd](args)
end

return {
  main = main
}
