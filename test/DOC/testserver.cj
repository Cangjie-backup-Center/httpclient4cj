internal import stdx.net.http.ServerBuilder
internal import std.net.{TcpServerSocket, SocketAddress, IPSocketAddress}
// internal import std.sync.sleep
// internal import std.time.Duration

func serve() {
    let serverSocket = TcpServerSocket(bindAt: 50060)
    let server = ServerBuilder().listener(serverSocket).build()
    server.distributor.register("/", {
        httpContext =>
        httpContext.responseBuilder.body("Hello".toArray())
        return
    })
    spawn {server.serve()}
    sleep(Duration.second)
    let addr = serverSocket.localAddress
    (addr as IPSocketAddress).getOrThrow().port
}
let port: UInt16 = serve()
