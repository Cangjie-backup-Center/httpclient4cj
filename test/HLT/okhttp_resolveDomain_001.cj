// 3rd_party_lib:httpclient4cj/build/httpclient4cj

import std.unittest.*
import std.unittest.testmacro.*
import std.io.*
import cangjie_tpc::httpclient4cj
import cangjie_tpc::httpclient4cj.*
import std.time.*
import stdx.net.http.*
import std.net.*
import stdx.encoding.url.*
import stdx.net.tls.*
import std.core.*
import std.fs.*
// import std.sync.sleep
import std.collection.*

@Test
public class okhttp_resolveDomain_001 {
    var port: UInt16 = 0
    func serve(){
        let serverSocket = TcpServerSocket(bindAt: 0)
        let server = ServerBuilder().listener(serverSocket).build()
        server.distributor.register("/1234", { httpContext =>
            let resp = "hello".toArray()
            httpContext.responseBuilder.body(resp)
            return
        })
        spawn{ server.serve() }
        sleep(Duration.second)
        port = (serverSocket.localAddress as IPSocketAddress).getOrThrow().port
    }

    @TestCase
    func okhttp_resolveDomain_001(): Unit {
        serve()
        let url = URL.parse("http://127.0.0.1:${port}/1234")
        var socketHost = url.hostName
        let arr:ArrayList<IPAddress> = resolveDomain(socketHost)

        println("resolveDomain.size:${arr.size}")
        @Assert(arr.size,1)
        var kv = arr.get(0).getOrThrow()
        println("SocketAddress:${kv}")
        // @Assert(kv[0].toString(),"ipv4")
        @Assert(kv.isIPv4())
        // println("Host:${kv.hostName}") // An exception has occurred:UnsupportedException: current not supported. SB
        // @Assert(kv[1].toString(),"[127, 0, 0, 1]")
    }
}