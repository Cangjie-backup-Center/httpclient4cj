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
import std.collection.*


@Test
public class okhttp_readHttp2HeadersList_001{
    @TestCase
    func okhttp_readHttp2HeadersList_001(): Unit {
        var headers=Header()
        headers.add(":status","200")
        var resp=Http2ExchangeCodec.readHttp2HeadersList(headers,httpclient4cj.Protocol.HTTP_2).build()
        @Assert(resp.getProtocol().toString(),"h2")
    }
}