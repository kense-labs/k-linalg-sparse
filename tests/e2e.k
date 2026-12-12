import std;
import linalg_sparse from "..";
fn main() {
    let id = [0, 1, 2]; let cols = [0, 1]; let unit = [1.0, 1.0]; let a = [2.0, 3.0, 4.0, 4.0, 6.0, 8.0];
    var x: f64[6] = [99.0; 6]; assert(linalg_sparse::multiply_sparse(id[..], cols[..], unit[..], 2, a[..], 2, 3, x[..]) == 0);
    for i in 6 { assert(x[i] == a[i]); }
    let zero = [0, 0, 0]; assert(linalg_sparse::multiply_sparse(zero[..], cols[0..0], unit[0..0], 2, a[..], 2, 3, x[..]) == 0);
    for i in 6 { assert(x[i] == 0.0); }
    let singular = [0, 2, 4]; let ci = [0, 1, 0, 1]; let vals = [2.0, 3.0, 4.0, 6.0]; let nullvec = [3.0, -2.0];
    assert(linalg_sparse::multiply_sparse(singular[..], ci[..], vals[..], 2, nullvec[..], 2, 1, x[0..2]) == 0 && x[0] == 0.0 && x[1] == 0.0);
    // NumPy 2.0.2 reference, PCG64 seed 418.
    let values = [-0.8691551089904336, -1.205098727062374, -1.0146653243951003, 1.3193619609344782, -1.4209691106030242, 0.8316789683017143]; let indices = [0, 1, 2, 2, 0, 2]; let pointers = [0, 3, 4, 6];
    let right = [-0.26156753673311045, -0.5948571262881923, 1.9247397132448731, 1.410914026064838, 0.1243530479312132, -0.415508962165524, 0.6686797353119308, 0.27175205154782467];
    let reference = [-2.2183353431788135, -0.761665050487683, 0.16406668116670461, -0.5482067191085557, 0.4751012046428768, 0.4997035367036644];
    assert(linalg_sparse::multiply_sparse(pointers[..], indices[..], values[..], 4, right[..], 4, 2, x[..]) == 0);
    for i in 6 { assert(abs(x[i] - reference[i]) < 1.0e-12); }
    assert(linalg_sparse::sparse_diagnostic(linalg_sparse::multiply_sparse(id[..], cols[..], unit[..], 3, a[..], 2, 3, x[..])) == "invalid shape");
    let bad = [0, 9223372036854775807, 2];
    assert(linalg_sparse::multiply_sparse(bad[..], cols[..], unit[..], 2, a[..], 2, 3, x[..]) == 2 && abs(x[0] - reference[0]) < 1.0e-12);
    print("E2E OK");
}
