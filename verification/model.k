import std;
import linalg_sparse from "..";
fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    var k = 0;
    let values = [2.0, 3.0]; let b = [5.0, 7.0];
    for mid in 5 { for i in 4 { for j in 4 { for row in 3 {
        let ptr = [0, mid - 1, 2]; let cols = [i - 1, j - 1]; var out = [99.0, 88.0];
        let rc = linalg_sparse::multiply_sparse(ptr[..], cols[..], values[..], 2, b[..], row, 1, out[..]);
        let same = i == 1 && j == 2;
        let want = row == 2 && ((mid == 2 && (i == 1 || i == 2) && (j == 1 || j == 2)) || ((mid == 1 || mid == 3) && same));
        var ok = out[0] == 99.0 && out[1] == 88.0;
        if want {
            let x = if i == 1 { 10.0 } else { 14.0 }; let y = if j == 1 { 15.0 } else { 21.0 };
            ok = out[0] == (if mid == 1 { 0.0 } else { if mid == 2 { x } else { 31.0 } }) && out[1] == (if mid == 1 { 31.0 } else { if mid == 2 { y } else { 0.0 } });
        }
        law(k, want, rc == 0, ok); k += 1;
    } } } }
}
