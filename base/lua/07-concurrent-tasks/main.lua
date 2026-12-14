local ffi = require("ffi")
local bit = require("bit")

local is_osx = ffi.os == "OSX"

if is_osx then
  ffi.cdef[[
    struct sockaddr_in {
      uint8_t sin_len;
      uint8_t sin_family;
      uint16_t sin_port;
      uint32_t sin_addr;
      char sin_zero[8];
    };
  ]]
else
  ffi.cdef[[
    struct sockaddr_in {
      uint16_t sin_family;
      uint16_t sin_port;
      uint32_t sin_addr;
      char sin_zero[8];
    };
  ]]
end

ffi.cdef[[
  struct pollfd {
    int fd;
    short events;
    short revents;
  };
  struct timeval {
    long tv_sec;
    int tv_usec;
  };
  int socket(int domain, int type, int protocol);
  int connect(int sockfd, const void *addr, uint32_t addrlen);
  int close(int fd);
  int fcntl(int fd, int cmd, ...);
  long send(int sockfd, const void *buf, size_t len, int flags);
  long recv(int sockfd, void *buf, size_t len, int flags);
  int getsockopt(int sockfd, int level, int optname, void *optval, uint32_t *optlen);
  int poll(struct pollfd *fds, unsigned long nfds, int timeout);
  uint32_t inet_addr(const char *cp);
  uint16_t htons(uint16_t hostshort);
  int gettimeofday(struct timeval *tv, void *tz);
]]

local C = ffi.C
local AF_INET = 2
local SOCK_STREAM = 1
local F_GETFL = 3
local F_SETFL = 4
local O_NONBLOCK = is_osx and 0x0004 or 0x0800
local SOL_SOCKET = is_osx and 0xffff or 1
local SO_ERROR = is_osx and 0x1007 or 4
local EINPROGRESS = is_osx and 36 or 115
local EAGAIN = is_osx and 35 or 11
local POLLIN = 0x0001
local POLLOUT = 0x0004
local POLLERR = 0x0008
local POLLHUP = 0x0010

local tv = ffi.new("struct timeval")
local function now_ms()
  C.gettimeofday(tv, nil)
  return tonumber(tv.tv_sec) * 1000.0 + tonumber(tv.tv_usec) / 1000.0
end

local function url_encode(str)
  return (str:gsub("([^A-Za-z0-9_%-%.~])", function(c)
    return string.format("%%%02X", string.byte(c))
  end))
end

local base_url = arg[1]
local jobs_path = arg[2]
local concurrency = tonumber(arg[3])
if not base_url or not jobs_path or not concurrency then
  io.stderr:write("Usage: main.lua <base_url> <jobs_file> <concurrency>\n")
  os.exit(1)
end
if concurrency < 1 then concurrency = 1 end

base_url = base_url:gsub("/+$", "")
local host, port_str = base_url:match("^http://([^:/]+):?(%d*)")
if not host then
  io.stderr:write("Unsupported base URL: " .. base_url .. "\n")
  os.exit(1)
end
if host == "localhost" then host = "127.0.0.1" end
local port = (port_str ~= "" and tonumber(port_str)) or 80

local addr = ffi.new("struct sockaddr_in")
if is_osx then
  addr.sin_len = ffi.sizeof("struct sockaddr_in")
end
addr.sin_family = AF_INET
addr.sin_port = C.htons(port)
addr.sin_addr = C.inet_addr(host)
local addr_len = ffi.sizeof("struct sockaddr_in")

local jobs = {}
local handle, err = io.open(jobs_path, "r")
if not handle then
  io.stderr:write("Failed to open jobs file: " .. tostring(err) .. "\n")
  os.exit(1)
end
for raw in handle:lines() do
  local line = raw:match("^%s*(.-)%s*$")
  if #line > 0 and line:sub(1, 1) ~= "#" then
    local id, tms = line:match("^(%S+)%s+(%d+)")
    if id and tms then
      jobs[#jobs + 1] = { id = id, timeout_ms = tonumber(tms) }
    end
  end
end
handle:close()

local results = {}
local active = {}
local next_job = 1
local recv_buf = ffi.new("char[4096]")
local err_val = ffi.new("int[1]")
local err_len = ffi.new("uint32_t[1]")

local function finish_slot(idx, status, detail)
  local slot = active[idx]
  if slot.fd >= 0 then
    C.close(slot.fd)
    slot.fd = -1
  end
  results[#results + 1] = { id = slot.id, status = status, detail = detail or 0 }
  table.remove(active, idx)
end

local function decode_chunked(body)
  local parts = {}
  local pos = 1
  local len = #body
  while pos <= len do
    local crlf = body:find("\r\n", pos, true)
    if not crlf then break end
    local size_hex = body:sub(pos, crlf - 1):match("^%s*([0-9a-fA-F]+)")
    if not size_hex then break end
    local size = tonumber(size_hex, 16)
    if not size or size == 0 then break end
    local data_start = crlf + 2
    parts[#parts + 1] = body:sub(data_start, data_start + size - 1)
    pos = data_start + size + 2
  end
  return table.concat(parts)
end

local function parse_response(raw_resp)
  local status_str = raw_resp:match("^HTTP/%d+%.%d+%s+(%d+)")
  if not status_str then
    return "timeout", 0
  end
  local code = tonumber(status_str)
  if code ~= 200 then
    return "http_error", code
  end
  local sep = raw_resp:find("\r\n\r\n", 1, true)
  local headers = sep and raw_resp:sub(1, sep - 1):lower() or ""
  local body = sep and raw_resp:sub(sep + 4) or ""
  if headers:find("transfer%-encoding:%s*chunked") then
    body = decode_chunked(body)
  end
  local trimmed = body:match("^%s*(.-)%s*$")
  local val = tonumber(trimmed)
  if not val then
    return "timeout", 0
  end
  return "ok", val
end

local function start_job(job)
  local fd = C.socket(AF_INET, SOCK_STREAM, 0)
  if fd < 0 then
    results[#results + 1] = { id = job.id, status = "timeout", detail = 0 }
    return
  end
  local flags = C.fcntl(fd, F_GETFL, 0)
  C.fcntl(fd, F_SETFL, ffi.cast("int", bit.bor(flags, O_NONBLOCK)))

  local rc = C.connect(fd, addr, addr_len)
  local state = "connecting"
  if rc == 0 then
    state = "writing"
  else
    local en = ffi.errno()
    if en ~= EINPROGRESS then
      C.close(fd)
      results[#results + 1] = { id = job.id, status = "timeout", detail = 0 }
      return
    end
  end

  local req = string.format(
    "GET /job/%s HTTP/1.1\r\nHost: %s:%d\r\nConnection: close\r\n\r\n",
    url_encode(job.id),
    host,
    port
  )
  active[#active + 1] = {
    id = job.id,
    deadline = now_ms() + job.timeout_ms,
    fd = fd,
    state = state,
    req = req,
    sent = 0,
    chunks = {},
  }
end

while next_job <= #jobs or #active > 0 do
  while #active < concurrency and next_job <= #jobs do
    start_job(jobs[next_job])
    next_job = next_job + 1
  end

  if #active == 0 then
    break
  end

  local now = now_ms()
  local min_wait = 50
  local n = #active
  local pfds = ffi.new("struct pollfd[?]", n)

  for i = 1, n do
    local slot = active[i]
    pfds[i - 1].fd = slot.fd
    if slot.state == "connecting" or slot.state == "writing" then
      pfds[i - 1].events = POLLOUT
    else
      pfds[i - 1].events = POLLIN
    end
    pfds[i - 1].revents = 0
    local rem = math.floor(slot.deadline - now)
    if rem < 1 then rem = 1 end
    if rem < min_wait then min_wait = rem end
  end

  C.poll(pfds, n, min_wait)
  now = now_ms()

  for i = n, 1, -1 do
    local slot = active[i]
    local revents = pfds[i - 1].revents

    if now >= slot.deadline then
      finish_slot(i, "timeout", 0)
    elseif slot.state == "connecting" then
      if bit.band(revents, bit.bor(POLLOUT, POLLERR, POLLHUP)) ~= 0 then
        err_val[0] = 0
        err_len[0] = 4
        C.getsockopt(slot.fd, SOL_SOCKET, SO_ERROR, err_val, err_len)
        if err_val[0] ~= 0 then
          finish_slot(i, "timeout", 0)
        else
          slot.state = "writing"
        end
      end
    elseif slot.state == "writing" then
      if bit.band(revents, bit.bor(POLLOUT, POLLERR, POLLHUP)) ~= 0 then
        local rem = #slot.req - slot.sent
        local ptr = ffi.cast("const char*", slot.req) + slot.sent
        local written = tonumber(C.send(slot.fd, ptr, rem, 0))
        if written > 0 then
          slot.sent = slot.sent + written
          if slot.sent >= #slot.req then
            slot.state = "reading"
          end
        elseif written < 0 then
          local en = ffi.errno()
          if en ~= EAGAIN then
            finish_slot(i, "timeout", 0)
          end
        end
      end
    elseif slot.state == "reading" then
      if bit.band(revents, bit.bor(POLLIN, POLLERR, POLLHUP)) ~= 0 then
        local done = false
        while true do
          local got = tonumber(C.recv(slot.fd, recv_buf, 4096, 0))
          if got > 0 then
            slot.chunks[#slot.chunks + 1] = ffi.string(recv_buf, got)
          elseif got == 0 then
            done = true
            break
          else
            local en = ffi.errno()
            if en == EAGAIN then
              break
            else
              done = true
              break
            end
          end
        end
        if done then
          local st, det = parse_response(table.concat(slot.chunks))
          finish_slot(i, st, det)
        end
      end
    end
  end
end

table.sort(results, function(a, b)
  return a.id < b.id
end)

local completed = 0
local failed = 0
local checksum = 0
local lines = {}

for i = 1, #results do
  local r = results[i]
  if r.status == "ok" then
    completed = completed + 1
    checksum = checksum + r.detail
    lines[#lines + 1] = string.format("%s ok %d", r.id, r.detail)
  elseif r.status == "http_error" then
    failed = failed + 1
    lines[#lines + 1] = string.format("%s http_error %d", r.id, r.detail)
  else
    failed = failed + 1
    lines[#lines + 1] = string.format("%s timeout", r.id)
  end
end

lines[#lines + 1] = string.format("completed %d failed %d checksum %d", completed, failed, checksum)
io.stdout:write(table.concat(lines, "\n") .. "\n")
