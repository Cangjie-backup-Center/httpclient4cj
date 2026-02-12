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
public class okhttp_H2Connection_01{
    @TestCase
    func okhttp_isHealthy_002(): Unit {
        let soc = TcpSocket("okhttp", port)
        soc.connect()
        let sc = SocketClient.SocketC(soc)
        let socket = OKSocket(sc, Option<Duration>.None, Option<Duration>.None)
        let h2conn = H2Connection(sc, BufferedOutputStream(socket), OkBuffer(socket))
        h2conn.start()
        @Assert(h2conn.isHealthy(),true)
        h2conn.close()
        @Assert(h2conn.isHealthy(),false)
    }
}