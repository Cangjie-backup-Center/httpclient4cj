// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import cangjie_tpc::httpclient4cj
import cangjie_tpc::httpclient4cj.*
import std.io.*

main() {
    let arr = ByteBuffer()
    arr.write("12345\n345\r\n".toArray())
    let buf = OkBuffer(arr)

    let s1 = buf.readUtf8LineStrict()
    if (s1 == "12345\n345") {
        return 0
    } else {
        return 1
    }
}
