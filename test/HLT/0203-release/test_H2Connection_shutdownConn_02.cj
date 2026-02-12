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
// import std.sync.sleep

public var port:UInt16=portTrans(36389)

@Test
public class okhttp_H2Connection_01{

    @TestCase
    func okhttp_shutdownConn_001(): Unit {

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
        h2conn.shutdownConn(ErrorCode.INADEQUATE_SECURITY)
        var flag=0
        try{
            var h2stream02=h2conn.newStream(request)
        }catch(e:Exception){
            @Assert(e.toString().contains("shutdown"),true)
            flag=1
        }
        @Assert(flag,1)
        sleep(10*Duration.millisecond)

    }
}