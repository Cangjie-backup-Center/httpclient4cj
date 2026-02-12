// DEPENDENCE: ../z_test.cj
// EXEC: cjc %import-path %L %l %f z_test.cj
// EXEC: ./main

import std.io.*
import cangjie_tpc::httpclient4cj
import cangjie_tpc::httpclient4cj.*
import std.time.*
import stdx.net.http.*
import std.net.*
import stdx.encoding.url.*
import stdx.net.tls.*
import std.core.*
// import std.sync.sleep

public var port: UInt16 = 50066
public let TEST_STR: String = "http2 server write"

main() {
    let formBody = FormBody.builder()
        .add("username", "admin")
        .add("password", "123456")
        .add("host", "%6D")
        .build()
    let request: httpclient4cj.Request = httpclient4cj.Request.builder()
        .url("http://okhttp:${portTrans(port)}/cangjie_test-1.0-SNAPSHOT/put")
        .header("User-Agent", "OkHttp-Example")
        .put(formBody)
        .header("content-type", formBody.contentType().getOrThrow().toString())
        .header("trailer", "123")
        .build()
    let soc = TcpSocket("okhttp", portTrans(port))
    soc.connect()
    let sc = SocketClient.SocketC(soc)
    let socket = OKSocket(sc, Option<Duration>.None, Option<Duration>.None)
    let h2conn = H2Connection(sc, BufferedOutputStream(socket), OkBuffer(socket))

    h2conn.start()
    let h2stream = h2conn.newStream(request)
    let sink = h2stream.getSink()
    let trailers = Header()
    trailers.add("kkk", "ttt")
    h2stream.enqueueTrailers(trailers)
    formBody.writeTo(sink)
    sink.close()
    h2stream.getSource().read(ByteBuffer(), 10)
    sleep(Duration.second)
    return 0
}
