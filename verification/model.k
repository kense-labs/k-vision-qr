import std;
import vision_qr from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let data = [10, 20]; // 10^20 = 30
    for ver in 0..5 {
        for fc in 2..4 {
            let gs = 17 + 4 * ver;
            let res = vision_qr::decode_qr(ver, gs, fc, data[..], 30);
            let expected = ver >= 1 && ver <= 4 && fc == 3;
            let post = if expected {
                res.rc == 0 && res.version == ver && res.checksum == 30
            } else {
                res.rc > 0
            };
            law(idx, expected, res.ok, post);
            idx += 1;
        }
    }
}
