// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import cangjie_tpc::httpclient4cj
import cangjie_tpc::httpclient4cj.*
import std.io.*
main() {
    var byteArrayStream = ByteBuffer(10)
    byteArrayStream.write("hello world".toArray())
    var okbuffer = OkBuffer(byteArrayStream)
    okbuffer.close()

    if (okbuffer.isClosed()) {
        return 0
    }
    return 1
}

