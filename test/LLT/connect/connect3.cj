// DEPENDENCE: ../z_test.cj
// EXEC: cjc %import-path %L %l %f z_test.cj
// EXEC: ./main
import stdx.net.http.*
import stdx.net.tls.*
import std.net.*
import cangjie_tpc::httpclient4cj
import cangjie_tpc::httpclient4cj.*
import std.io.*

main() {
    let socket = TcpSocket("www.baidu.com", portTrans(80))
    let socketC = SocketC(socket)
    let request: httpclient4cj.Request = httpclient4cj.Request.builder()
        .url("http://36.152.44.95/index.html")
        .header("User-Agent", "OkHttp-Example")
        .build()
    let requestStream = ByteBuffer()
    let req4cj = toHttpRequest(request)
    req4cj.copyTo(requestStream)
    socketC.connect()
    socketC.write(readToEnd(requestStream))
    var readBuf: Array<Byte> = Array<Byte>(1024, repeat: 0)
    socketC.read(readBuf)
    socketC.close()
}
