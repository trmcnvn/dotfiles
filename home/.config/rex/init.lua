rex.action{
  name = "zeron_wake",
  title = "Wake Zeron chat",
  args = { chat = "string", text = "string" },
  run = function(_, args)
    local function rpc(msg) return rex.json.encode(msg) .. "\n" end
    local stdin = rpc{ jsonrpc = "2.0", id = 1, method = "initialize", params = {
        protocolVersion = "2025-06-18", capabilities = {}, clientInfo = { name = "rex", version = "0" } } }
      .. rpc{ jsonrpc = "2.0", method = "notifications/initialized" }
      .. rpc{ jsonrpc = "2.0", id = 2, method = "tools/call", params = {
        name = "send_message", arguments = { chat = args.chat, text = args.text } } }
    local result = rex.exec({ "env", "-u", "ZERON_CHAT_ID", "-u", "ZERON_ORIGIN",
      "/Applications/Zeron.app/Contents/MacOS/zeron", "mcp" }, { stdin = stdin })
    if not result.ok or not result.stdout:find('"id":2', 1, true) or result.stdout:find('"isError":true', 1, true) then
      error("zeron send_message failed: " .. result.stderr .. result.stdout)
    end
    return { sent = true }
  end,
}
