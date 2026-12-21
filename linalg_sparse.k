namespace linalg_sparse;
import std;
import math;
inline fn sparse_diagnostic(rc: i64) -> const u8[:] {
    if rc == 1 { return "invalid shape"; } if rc == 2 { return "invalid CSR"; } if rc == 3 { return "invalid value"; } if rc == 4 { return "non-finite result"; } return "ok";
}
fn multiply_sparse(ptr: const i64[:], cols: const i64[:], values: const f64[:], width: i64, rhs: const f64[:], rows: i64, n: i64, out: f64[:]) -> i64 {
    let m = ptr.len - 1;
    if m <= 0 || m > 1048576 || width < 1 || width > 1048576 || rows != width || n < 1 || n > 1048576 || rhs.len != rows * n || out.len != m * n || out.len > 4194304 { return 1; }
    if cols.len != values.len || ptr[0] != 0 || ptr[m] != cols.len { return 2; }
    for i in m {
        let start = ptr[i]; let end = ptr[i + 1];
        if start < 0 || end < start || end > cols.len { return 2; }
        var last = -1;
        let row_cols = cols[start..end];
        for j in row_cols.len {
            let col = row_cols[j]; if col < 0 || col <= last || col >= width { return 2; } last = col;
        }
    }
    for x in values { if !is_finite(x) { return 3; } }
    for x in rhs { if !is_finite(x) { return 3; } }
    var tmp: f64[>..] = []; tmp.resize(out.len, 0.0);
    for i in m {
        let start = ptr[i]; let end = ptr[i + 1];
        let rvals = values[start..end]; let rcols = cols[start..end];
        let t_row = tmp[i * n..i * n + n];
        for j in n {
            var sum = 0.0; var adjustment = 0.0;
            for k in rvals.len {
                let term = rvals[k] * rhs[rcols[k] * n + j]; let next = sum + term;
                if abs(sum) >= abs(term) { adjustment += (sum - next) + term; } else { adjustment += (term - next) + sum; }
                sum = next;
            }
            let value = sum + adjustment; if !is_finite(value) { return 4; } t_row[j] = value;
        }
    }
    for i in out.len { out[i] = tmp[i]; } return 0;
}
