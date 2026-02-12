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
    func okhttp_close_001(): Unit {
        let soc = TcpSocket("okhttp", port)
        soc.connect()
        let sc = SocketClient.SocketC(soc)
        let socket = OKSocket(sc, Option<Duration>.None, Option<Duration>.None)
        let h2conn = H2Connection(sc, BufferedOutputStream(socket), OkBuffer(socket))
        let formBody = FormBody.builder()
                            .add("username", "admin")
                            .add("password", "123456")
                            .add("host","%6D")
                            .build()
        let request: httpclient4cj.Request = httpclient4cj.Request.builder().url("http://okhttp:${port}/foo")
                                                            .header("User-Agent", "OkHttp-Example").put(formBody)
                                                            .header("content-type",formBody.contentType().getOrThrow().toString())
                                                            .build()
        h2conn.start()
        var h2stream=h2conn.newStream(request)
        @Assert(h2stream.isOpen(),true)
        h2stream.close(ErrorCode.NO_ERROR,"ErrorCode.NO_ERROR")
        @Assert(h2stream.isOpen(),false)
        @Assert(h2stream.getErrorCode().getOrThrow().toString().contains("NO_ERROR"),true)
    }
    @TestCase
    func okhttp_close_002(): Unit {
        let soc = TcpSocket("okhttp", port)
        soc.connect()
        let sc = SocketClient.SocketC(soc)
        let socket = OKSocket(sc, Option<Duration>.None, Option<Duration>.None)
        let h2conn = H2Connection(sc, BufferedOutputStream(socket), OkBuffer(socket))
        let formBody = FormBody.builder()
                            .add("username", "admin")
                            .add("password", "123456")
                            .add("host","%6D")
                            .build()
        let request: httpclient4cj.Request = httpclient4cj.Request.builder().url("http://okhttp:${port}/foo")
                                                            .header("User-Agent", "OkHttp-Example").put(formBody)
                                                            .header("content-type",formBody.contentType().getOrThrow().toString())
                                                            .build()
        h2conn.start()
        var h2stream=h2conn.newStream(request)
        @Assert(h2stream.isOpen(),true)
        h2stream.close(ErrorCode.INTERNAL_ERROR,"ErrorCode.INTERNAL_ERROR")
        @Assert(h2stream.isOpen(),false)
        @Assert(h2stream.getErrorCode().getOrThrow().toString().contains("INTERNAL_ERROR"),true)
    }
}