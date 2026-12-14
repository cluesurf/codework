library "code";
import Cpp inline """
#include <algorithm>
#include <cmath>
#include <cstdint>
#include <cstdlib>
#include <limits>
#include <string>
#include <thread>
#include <vector>

struct P6Header {
  size_t width = 0;
  size_t height = 0;
  size_t offset = 0;
};

struct ImageResult {
  bool ok = false;
  std::string error;
  size_t width = 0;
  size_t height = 0;
  int min_byte = 0;
  int max_byte = 0;
  double mean = 0.0;
  uint64_t sum = 0;
  std::vector<unsigned char> pixels;
};

static bool ParseP6Header(const std::vector<unsigned char>& buffer, P6Header& out) {
  size_t index = 0;
  std::vector<std::string> tokens;
  while (tokens.size() < 4 && index < buffer.size()) {
    while (index < buffer.size() &&
           (buffer[index] == ' ' || buffer[index] == '\t' || buffer[index] == '\n' || buffer[index] == '\r')) {
      ++index;
    }
    if (index < buffer.size() && buffer[index] == '#') {
      while (index < buffer.size() && buffer[index] != '\n') ++index;
      continue;
    }
    size_t start = index;
    while (index < buffer.size() &&
           buffer[index] != ' ' && buffer[index] != '\t' &&
           buffer[index] != '\n' && buffer[index] != '\r' &&
           buffer[index] != '#') {
      ++index;
    }
    if (index > start) {
      tokens.emplace_back(reinterpret_cast<const char*>(buffer.data() + start), index - start);
    }
  }
  if (tokens.size() < 4 || tokens[0] != "P6" || std::strtol(tokens[3].c_str(), nullptr, 10) != 255) {
    return false;
  }
  out.width = static_cast<size_t>(std::strtoull(tokens[1].c_str(), nullptr, 10));
  out.height = static_cast<size_t>(std::strtoull(tokens[2].c_str(), nullptr, 10));
  out.offset = index + 1;
  return true;
}

static inline int ClampInt(int v, int lo, int hi) {
  return v < lo ? lo : (v > hi ? hi : v);
}

ImageResult ProcessImageBytes(const std::vector<unsigned char>& raw, size_t out_w, size_t out_h, size_t workers) {
  ImageResult res;
  if (out_w == 0 || out_h == 0) {
    res.error = "Invalid output dimensions";
    return res;
  }

  P6Header header;
  if (!ParseP6Header(raw, header)) {
    res.error = "Expected binary P6 PPM with maxval 255";
    return res;
  }

  const size_t in_w = header.width;
  const size_t in_h = header.height;
  const size_t in_count = in_w * in_h;
  if (raw.size() < header.offset + in_count * 3) {
    res.error = "Truncated P6 pixel payload";
    return res;
  }

  std::vector<double> gray(in_count);
  for (size_t i = 0; i < in_count; ++i) {
    const size_t p = header.offset + i * 3;
    gray[i] = 0.299 * raw[p] + 0.587 * raw[p + 1] + 0.114 * raw[p + 2];
  }

  const size_t thread_count = std::max<size_t>(1, std::min(workers, out_h));
  const size_t rows_per_chunk = (out_h + thread_count - 1) / thread_count;

  auto run_rows = [&](auto&& fn) {
    if (thread_count <= 1) {
      fn(0, 0, out_h);
      return;
    }
    std::vector<std::thread> pool;
    pool.reserve(thread_count);
    for (size_t t = 0; t < thread_count; ++t) {
      size_t y0 = t * rows_per_chunk;
      size_t y1 = std::min(out_h, y0 + rows_per_chunk);
      if (y0 >= y1) break;
      pool.emplace_back([&, t, y0, y1]() { fn(t, y0, y1); });
    }
    for (auto& th : pool) th.join();
  };

  const size_t out_count = out_w * out_h;
  std::vector<double> resized(out_count);
  run_rows([&](size_t, size_t y_start, size_t y_end) {
    for (size_t dy = y_start; dy < y_end; ++dy) {
      double sy = out_h > 1 ? static_cast<double>(dy * (in_h - 1)) / static_cast<double>(out_h - 1) : 0.0;
      size_t y0 = static_cast<size_t>(std::floor(sy));
      size_t y1 = std::min(y0 + 1, in_h - 1);
      double fy = sy - static_cast<double>(y0);
      for (size_t dx = 0; dx < out_w; ++dx) {
        double sx = out_w > 1 ? static_cast<double>(dx * (in_w - 1)) / static_cast<double>(out_w - 1) : 0.0;
        size_t x0 = static_cast<size_t>(std::floor(sx));
        size_t x1 = std::min(x0 + 1, in_w - 1);
        double fx = sx - static_cast<double>(x0);
        resized[dy * out_w + dx] =
            (1.0 - fx) * (1.0 - fy) * gray[y0 * in_w + x0] +
            fx * (1.0 - fy) * gray[y0 * in_w + x1] +
            (1.0 - fx) * fy * gray[y1 * in_w + x0] +
            fx * fy * gray[y1 * in_w + x1];
      }
    }
  });

  static constexpr double weights[5] = {1.0, 4.0, 6.0, 4.0, 1.0};
  std::vector<double> blurred(out_count);
  const int out_w_int = static_cast<int>(out_w);
  const int out_h_int = static_cast<int>(out_h);

  run_rows([&](size_t, size_t y_start, size_t y_end) {
    for (size_t y = y_start; y < y_end; ++y) {
      int yi = static_cast<int>(y);
      for (int x = 0; x < out_w_int; ++x) {
        double acc = 0.0;
        for (int ky = -2; ky <= 2; ++ky) {
          int sy = ClampInt(yi + ky, 0, out_h_int - 1);
          double wy = weights[ky + 2];
          for (int kx = -2; kx <= 2; ++kx) {
            int sx = ClampInt(x + kx, 0, out_w_int - 1);
            acc += resized[static_cast<size_t>(sy) * out_w + static_cast<size_t>(sx)] * wy * weights[kx + 2];
          }
        }
        blurred[y * out_w + static_cast<size_t>(x)] = acc / 256.0;
      }
    }
  });

  std::vector<double> edges(out_count);
  std::vector<double> local_min(thread_count, std::numeric_limits<double>::infinity());
  std::vector<double> local_max(thread_count, -std::numeric_limits<double>::infinity());

  run_rows([&](size_t tid, size_t y_start, size_t y_end) {
    double lmin = std::numeric_limits<double>::infinity();
    double lmax = -std::numeric_limits<double>::infinity();
    for (size_t y = y_start; y < y_end; ++y) {
      int yi = static_cast<int>(y);
      size_t ym1 = static_cast<size_t>(ClampInt(yi - 1, 0, out_h_int - 1)) * out_w;
      size_t y0 = y * out_w;
      size_t yp1 = static_cast<size_t>(ClampInt(yi + 1, 0, out_h_int - 1)) * out_w;
      for (int x = 0; x < out_w_int; ++x) {
        size_t xm1 = static_cast<size_t>(ClampInt(x - 1, 0, out_w_int - 1));
        size_t xc = static_cast<size_t>(x);
        size_t xp1 = static_cast<size_t>(ClampInt(x + 1, 0, out_w_int - 1));
        double gx = -blurred[ym1 + xm1] + blurred[ym1 + xp1] -
                    2.0 * blurred[y0 + xm1] + 2.0 * blurred[y0 + xp1] -
                    blurred[yp1 + xm1] + blurred[yp1 + xp1];
        double gy = -blurred[ym1 + xm1] - 2.0 * blurred[ym1 + xc] - blurred[ym1 + xp1] +
                    blurred[yp1 + xm1] + 2.0 * blurred[yp1 + xc] + blurred[yp1 + xp1];
        double mag = std::hypot(gx, gy);
        edges[y0 + xc] = mag;
        if (mag < lmin) lmin = mag;
        if (mag > lmax) lmax = mag;
      }
    }
    local_min[tid] = lmin;
    local_max[tid] = lmax;
  });

  double min_val = *std::min_element(local_min.begin(), local_min.end());
  double max_val = *std::max_element(local_max.begin(), local_max.end());

  res.pixels.assign(out_count, 0);
  const double span = max_val - min_val;
  int min_byte = 255;
  int max_byte = 0;
  uint64_t sum = 0;

  for (size_t i = 0; i < out_count; ++i) {
    int val = span < 1e-12
        ? 0
        : ClampInt(static_cast<int>(std::floor(((edges[i] - min_val) * 255.0) / span + 0.5)), 0, 255);
    res.pixels[i] = static_cast<unsigned char>(val);
    if (val < min_byte) min_byte = val;
    if (val > max_byte) max_byte = val;
    sum += static_cast<uint64_t>(val);
  }

  res.ok = true;
  res.width = out_w;
  res.height = out_h;
  res.min_byte = min_byte;
  res.max_byte = max_byte;
  res.sum = sum;
  res.mean = static_cast<double>(sum) / static_cast<double>(out_count);
  return res;
}
""";

fn ProcessImage(raw: Cpp.std.vector(u8), out_w: Cpp.size_t, out_h: Cpp.size_t, workers: Cpp.size_t) -> Cpp.ImageResult {
  return Cpp.ProcessImageBytes(raw, out_w, out_h, workers);
}
