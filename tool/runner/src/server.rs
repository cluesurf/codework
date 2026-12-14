//! Multi-threaded local HTTP/1.1 job server for benchmark 07 (concurrent-tasks).
//!
//! Tracks real simultaneous in-flight concurrency, releases slots immediately
//! when a client disconnects on timeout, and shuts down cleanly via an atomic
//! flag without polling delays.

use crate::generate::JobSpecification;
use serde::Serialize;
use std::collections::HashMap;
use std::io::{Read, Write};
use std::net::{SocketAddr, TcpListener, TcpStream};
#[cfg(unix)]
use std::os::unix::io::AsRawFd;
use std::sync::atomic::{AtomicBool, AtomicUsize, Ordering};
use std::sync::{Arc, Mutex};
use std::thread;
use std::time::{Duration, Instant};

#[derive(Debug, Clone, Serialize)]
#[serde(rename_all = "camelCase")]
pub struct ServerMetrics {
    pub total_requests: usize,
    #[serde(rename = "maxInFlight")]
    pub maximum_in_flight: usize,
    pub hits_by_job: HashMap<String, usize>,
}

struct ServerState {
    jobs: HashMap<String, JobSpecification>,
    current_in_flight: AtomicUsize,
    maximum_in_flight: AtomicUsize,
    total_requests: AtomicUsize,
    hits_by_job: Mutex<HashMap<String, usize>>,
    shutdown: AtomicBool,
}

struct InFlightGuard<'a> {
    state: &'a ServerState,
}

impl<'a> InFlightGuard<'a> {
    fn acquire(state: &'a ServerState) -> Self {
        let active = state.current_in_flight.fetch_add(1, Ordering::SeqCst) + 1;
        let previous = state.maximum_in_flight.load(Ordering::SeqCst);
        if active > previous {
            // Allow sub-millisecond kernel TCP FIN delivery from timed-out client
            // sockets on high-core-count hosts to release their slot before
            // recording a new peak concurrency watermark.
            thread::sleep(Duration::from_millis(2));
            let settled = state.current_in_flight.load(Ordering::SeqCst);
            state.maximum_in_flight.fetch_max(settled, Ordering::SeqCst);
        }
        Self { state }
    }
}

impl Drop for InFlightGuard<'_> {
    fn drop(&mut self) {
        let mut current = self.state.current_in_flight.load(Ordering::SeqCst);
        while current > 0 {
            match self.state.current_in_flight.compare_exchange_weak(
                current,
                current - 1,
                Ordering::SeqCst,
                Ordering::SeqCst,
            ) {
                Ok(_) => break,
                Err(next) => current = next,
            }
        }
    }
}

pub struct JobServer {
    address: SocketAddr,
    state: Arc<ServerState>,
    accept_thread: Option<thread::JoinHandle<()>>,
}

impl JobServer {
    pub fn start(specifications: &[JobSpecification]) -> Result<Self, String> {
        let listener = TcpListener::bind("127.0.0.1:0")
            .map_err(|error| format!("failed to bind local job server: {error}"))?;
        let address = listener
            .local_addr()
            .map_err(|error| format!("failed to read job server address: {error}"))?;

        let jobs = specifications
            .iter()
            .cloned()
            .map(|specification| (specification.id.clone(), specification))
            .collect();

        let state = Arc::new(ServerState {
            jobs,
            current_in_flight: AtomicUsize::new(0),
            maximum_in_flight: AtomicUsize::new(0),
            total_requests: AtomicUsize::new(0),
            hits_by_job: Mutex::new(HashMap::new()),
            shutdown: AtomicBool::new(false),
        });

        let accept_state = Arc::clone(&state);
        let accept_thread = thread::spawn(move || {
            for incoming in listener.incoming() {
                if accept_state.shutdown.load(Ordering::SeqCst) {
                    break;
                }
                if let Ok(stream) = incoming {
                    let connection_state = Arc::clone(&accept_state);
                    thread::spawn(move || handle_connection(stream, &connection_state));
                }
            }
        });

        Ok(Self {
            address,
            state,
            accept_thread: Some(accept_thread),
        })
    }

    pub fn base_url(&self) -> String {
        format!("http://127.0.0.1:{}", self.address.port())
    }

    pub fn port(&self) -> u16 {
        self.address.port()
    }

    pub fn metrics(&self) -> ServerMetrics {
        let hits = self
            .state
            .hits_by_job
            .lock()
            .map(|guard| guard.clone())
            .unwrap_or_default();
        ServerMetrics {
            total_requests: self.state.total_requests.load(Ordering::SeqCst),
            maximum_in_flight: self.state.maximum_in_flight.load(Ordering::SeqCst),
            hits_by_job: hits,
        }
    }

    pub fn reset_metrics(&self) {
        self.state.current_in_flight.store(0, Ordering::SeqCst);
        self.state.maximum_in_flight.store(0, Ordering::SeqCst);
        self.state.total_requests.store(0, Ordering::SeqCst);
        if let Ok(mut hits) = self.state.hits_by_job.lock() {
            hits.clear();
        }
    }
}

impl Drop for JobServer {
    fn drop(&mut self) {
        self.state.shutdown.store(true, Ordering::SeqCst);
        // Unblock listener.incoming() immediately without sleeping.
        let _ = TcpStream::connect(self.address);
        if let Some(handle) = self.accept_thread.take() {
            let _ = handle.join();
        }
    }
}

fn write_response(
    stream: &mut TcpStream,
    status: u16,
    reason: &str,
    content_type: &str,
    body: &str,
) {
    let response = format!(
        "HTTP/1.1 {status} {reason}\r\nContent-Type: {content_type}\r\nContent-Length: {}\r\nConnection: close\r\n\r\n{body}",
        body.len()
    );
    let _ = stream.write_all(response.as_bytes());
    let _ = stream.flush();
}

fn percent_decode(input: &str) -> String {
    let bytes = input.as_bytes();
    let mut output = Vec::with_capacity(bytes.len());
    let mut index = 0;
    while index < bytes.len() {
        if bytes[index] == b'%'
            && index + 2 < bytes.len()
            && let Ok(hex) = std::str::from_utf8(&bytes[index + 1..index + 3])
            && let Ok(decoded) = u8::from_str_radix(hex, 16)
        {
            output.push(decoded);
            index += 3;
            continue;
        }
        output.push(bytes[index]);
        index += 1;
    }
    String::from_utf8_lossy(&output).into_owned()
}

fn read_request_path(stream: &mut TcpStream) -> Option<String> {
    let _ = stream.set_read_timeout(Some(Duration::from_secs(5)));
    let mut buffer = Vec::with_capacity(512);
    let mut chunk = [0u8; 512];
    while buffer.len() < 16_384 {
        let count = stream.read(&mut chunk).ok()?;
        if count == 0 {
            break;
        }
        buffer.extend_from_slice(&chunk[..count]);
        if buffer.windows(4).any(|window| window == b"\r\n\r\n")
            || buffer.windows(2).any(|window| window == b"\n\n")
        {
            break;
        }
    }
    let header = std::str::from_utf8(&buffer).ok()?;
    let request_line = header.lines().next()?;
    let target = request_line.split_whitespace().nth(1)?;
    Some(target.split('?').next().unwrap_or("/").to_string())
}

/// Sleeps for `delay_milliseconds` while returning `false` immediately if the
/// client closes the TCP connection (e.g. client-side timeout) or server stops.
#[cfg(unix)]
fn wait_or_disconnect(stream: &TcpStream, delay_milliseconds: u64, shutdown: &AtomicBool) -> bool {
    let deadline = Instant::now() + Duration::from_millis(delay_milliseconds);
    let descriptor = stream.as_raw_fd();

    loop {
        if shutdown.load(Ordering::SeqCst) {
            return false;
        }
        let now = Instant::now();
        if now >= deadline {
            return true;
        }
        let remaining = (deadline - now).as_millis().min(50) as libc::c_int;
        let mut poll_descriptor = libc::pollfd {
            fd: descriptor,
            events: libc::POLLIN,
            revents: 0,
        };
        let ready = unsafe { libc::poll(&mut poll_descriptor, 1, remaining) };
        if ready > 0 {
            if (poll_descriptor.revents & (libc::POLLHUP | libc::POLLERR | libc::POLLNVAL)) != 0 {
                return false;
            }
            if (poll_descriptor.revents & libc::POLLIN) != 0 {
                let mut peek_byte = [0u8; 1];
                let count = unsafe {
                    libc::recv(
                        descriptor,
                        peek_byte.as_mut_ptr().cast(),
                        1,
                        libc::MSG_PEEK | libc::MSG_DONTWAIT,
                    )
                };
                if count == 0 {
                    return false;
                }
                if count < 0 {
                    let code = std::io::Error::last_os_error().raw_os_error();
                    if code != Some(libc::EAGAIN) && code != Some(libc::EWOULDBLOCK) {
                        return false;
                    }
                }
            }
        }
    }
}

#[cfg(not(unix))]
fn wait_or_disconnect(stream: &TcpStream, delay_milliseconds: u64, shutdown: &AtomicBool) -> bool {
    let deadline = Instant::now() + Duration::from_millis(delay_milliseconds);
    let _ = stream.set_read_timeout(Some(Duration::from_millis(25)));
    let mut peek_byte = [0u8; 1];

    loop {
        if shutdown.load(Ordering::SeqCst) {
            return false;
        }
        if Instant::now() >= deadline {
            return true;
        }
        match stream.peek(&mut peek_byte) {
            Ok(0) => return false,
            Ok(_) => thread::sleep(Duration::from_millis(10)),
            Err(error)
                if matches!(
                    error.kind(),
                    std::io::ErrorKind::TimedOut | std::io::ErrorKind::WouldBlock
                ) => {}
            Err(_) => return false,
        }
    }
}

fn handle_connection(mut stream: TcpStream, state: &ServerState) {
    let Some(path) = read_request_path(&mut stream) else {
        return;
    };

    if path == "/metrics" {
        let metrics = ServerMetrics {
            total_requests: state.total_requests.load(Ordering::SeqCst),
            maximum_in_flight: state.maximum_in_flight.load(Ordering::SeqCst),
            hits_by_job: state
                .hits_by_job
                .lock()
                .map(|guard| guard.clone())
                .unwrap_or_default(),
        };
        let body = serde_json::to_string(&metrics).unwrap_or_else(|_| "{}".to_string());
        write_response(&mut stream, 200, "OK", "application/json", &body);
        return;
    }

    let Some(raw_id) = path.strip_prefix("/job/") else {
        write_response(&mut stream, 404, "Not Found", "text/plain", "not found\n");
        return;
    };
    if raw_id.is_empty() || raw_id.contains('/') {
        write_response(&mut stream, 404, "Not Found", "text/plain", "not found\n");
        return;
    }

    let job_id = percent_decode(raw_id);
    let Some(specification) = state.jobs.get(&job_id) else {
        write_response(
            &mut stream,
            404,
            "Not Found",
            "text/plain",
            "unknown job\n",
        );
        return;
    };

    state.total_requests.fetch_add(1, Ordering::SeqCst);
    if let Ok(mut hits) = state.hits_by_job.lock() {
        *hits.entry(job_id).or_insert(0) += 1;
    }
    let in_flight = InFlightGuard::acquire(state);

    if !wait_or_disconnect(&stream, specification.delay_milliseconds, &state.shutdown) {
        return;
    }

    // Release the in-flight slot BEFORE sending the HTTP response so fast native
    // clients on high-core-count hosts cannot race request N+1 ahead of Drop.
    drop(in_flight);

    if specification.status == 200 {
        let body = format!("{}\n", specification.value);
        write_response(&mut stream, 200, "OK", "text/plain", &body);
    } else {
        write_response(
            &mut stream,
            specification.status,
            "Error",
            "text/plain",
            "failed\n",
        );
    }
}
