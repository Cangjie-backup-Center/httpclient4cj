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
    func okhttp_start_002(): Unit {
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

        var h2stream=h2conn.newStream(request)
        var ba=ByteBuffer()
        var arr01=Array<Byte>(100,repeat:8)
        ba.write(arr01)
        h2conn.writeData(h2stream.getId(),true,ba,100)
        h2conn.start()
        sleep(Duration.second)
        var flag=1
        try{
            h2conn.writeData(h2stream.getId(),true,ba,100)
        }catch(e:Exception){
            flag=0
        }
        @Assert(flag,0)
        @Assert(h2stream.getErrorCode().getOrThrow().toString(),"PROTOCOL_ERROR")
    }
}