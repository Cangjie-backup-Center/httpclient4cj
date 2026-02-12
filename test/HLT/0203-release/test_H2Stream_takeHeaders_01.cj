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

public var port:UInt16=portTrans(36389)

@Test
public class okhttp_H2Stream_01{

    @TestCase
    func okhttp_takeHeaders_001(): Unit {
        let formBody = FormBody.builder()
                            .add("username", "admin")
                            .add("password", "123456")
                            .add("host","%6D")
                            .build()
        let request: httpclient4cj.Request = httpclient4cj.Request.builder().url("http://okhttp:${port}/foo")
                                                            .header("User-Agent", "OkHttp-Example")
                                                            .header("content-type",formBody.contentType().getOrThrow().toString())
                                                            .build()
        let soc = TcpSocket("okhttp", port)
        soc.connect()
        let sc = SocketClient.SocketC(soc)
        let socket = OKSocket(sc, Option<Duration>.None, Option<Duration>.None)
        let h2conn = H2Connection(sc, BufferedOutputStream(socket), OkBuffer(socket))

        h2conn.start()
        let stream = h2conn.newStream(request)
        var allKeys=stream.takeHeaders()
        var headers=""
        for((k,v) in allKeys) {
            headers=headers+k+":"+v[0]+"  "
        }
        println(headers)
        @Assert(headers.contains("status"))
        @Assert(headers.contains("content-type"))
        @Assert(headers.contains("content-length"))
        @Assert(headers.contains("date"))
    }
}