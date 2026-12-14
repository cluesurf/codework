extends RefCounted

static func parse_origin(base_url: String) -> Array:
	var stripped: String = base_url
	if stripped.begins_with("http://"):
		stripped = stripped.substr(7)
	elif stripped.begins_with("https://"):
		stripped = stripped.substr(8)
	var slash: int = stripped.find("/")
	var host_port: String = stripped if slash == -1 else stripped.substr(0, slash)
	var prefix: String = "" if slash == -1 else stripped.substr(slash).trim_suffix("/")
	var colon: int = host_port.rfind(":")
	if colon == -1:
		return [host_port, 80, prefix]
	return [host_port.substr(0, colon), int(host_port.substr(colon + 1)), prefix]

static func fetch_job(host: String, port: int, prefix: String, job_id: String, timeout_ms: int) -> Array:
	var deadline: int = Time.get_ticks_msec() + maxi(1, timeout_ms)
	var peer := StreamPeerTCP.new()
	if peer.connect_to_host(host, port) != OK:
		return [job_id, "timeout", 0]

	while true:
		peer.poll()
		var status := peer.get_status()
		if status == StreamPeerTCP.STATUS_CONNECTED:
			break
		if status == StreamPeerTCP.STATUS_ERROR or status == StreamPeerTCP.STATUS_NONE:
			return [job_id, "timeout", 0]
		if Time.get_ticks_msec() >= deadline:
			peer.disconnect_from_host()
			return [job_id, "timeout", 0]
		OS.delay_msec(1)

	var path: String = "%s/job/%s" % [prefix, job_id.uri_encode()]
	var request: String = "GET %s HTTP/1.1\r\nHost: %s:%d\r\nConnection: close\r\n\r\n" % [path, host, port]
	if peer.put_data(request.to_utf8_buffer()) != OK:
		peer.disconnect_from_host()
		return [job_id, "timeout", 0]

	var response_bytes := PackedByteArray()
	while true:
		peer.poll()
		var avail: int = peer.get_available_bytes()
		if avail > 0:
			var chunk: Array = peer.get_data(avail)
			if chunk[0] == OK:
				response_bytes.append_array(chunk[1])
		var st := peer.get_status()
		if st == StreamPeerTCP.STATUS_NONE or st == StreamPeerTCP.STATUS_ERROR:
			break
		if Time.get_ticks_msec() >= deadline:
			peer.disconnect_from_host()
			return [job_id, "timeout", 0]
		if avail == 0:
			OS.delay_msec(1)

	peer.disconnect_from_host()
	var text: String = response_bytes.get_string_from_utf8()
	var header_end: int = text.find("\r\n\r\n")
	if header_end == -1:
		return [job_id, "timeout", 0]
	var head: String = text.substr(0, header_end)
	var body: String = text.substr(header_end + 4).strip_edges()
	var first_line: String = head.split("\r\n")[0]
	var parts: PackedStringArray = first_line.split(" ", false)
	if parts.size() < 2:
		return [job_id, "timeout", 0]
	var http_status: int = int(parts[1])
	if http_status != 200:
		return [job_id, "http_error", http_status]
	return [job_id, "ok", int(body)]

static func run_jobs(base_url: String, jobs: Array, concurrency: int) -> PackedStringArray:
	var origin: Array = parse_origin(base_url)
	var host: String = origin[0]
	var port: int = origin[1]
	var prefix: String = origin[2]

	var worker_count: int = mini(maxi(1, concurrency), maxi(1, jobs.size()))
	var mutex := Mutex.new()
	var next_index: Array = [0]
	var results: Array = []
	results.resize(jobs.size())

	var worker_fn := func() -> void:
		while true:
			mutex.lock()
			var idx: int = next_index[0]
			if idx >= jobs.size():
				mutex.unlock()
				return
			next_index[0] = idx + 1
			mutex.unlock()
			var job: Array = jobs[idx]
			results[idx] = fetch_job(host, port, prefix, job[0], job[1])

	var threads: Array[Thread] = []
	for _w in range(worker_count):
		var thread := Thread.new()
		thread.start(worker_fn)
		threads.append(thread)
	for thread in threads:
		thread.wait_to_finish()

	results.sort_custom(func(a: Array, b: Array) -> bool:
		return String(a[0]) < String(b[0])
	)

	var ok_count: int = 0
	var fail_count: int = 0
	var checksum: int = 0
	var lines := PackedStringArray()
	for entry in results:
		if entry[1] == "ok":
			ok_count += 1
			checksum += int(entry[2])
			lines.append("%s ok %d" % [entry[0], entry[2]])
		elif entry[1] == "http_error":
			fail_count += 1
			lines.append("%s http_error %d" % [entry[0], entry[2]])
		else:
			fail_count += 1
			lines.append("%s timeout" % entry[0])
	lines.append("completed %d failed %d checksum %d" % [ok_count, fail_count, checksum])
	return lines
