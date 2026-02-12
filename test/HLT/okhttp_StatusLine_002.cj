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


@Test
public class okhttp_StatusLine_002{

    @TestCase
    func okhttp_StatusLine_002(): Unit {

        var stl = StatusLine(httpclient4cj.Protocol.HTTP_1_1,Int64(200),"OK")
        
        @Assert(stl.protocol.toString(),httpclient4cj.Protocol.HTTP_1_1.toString())
        @Assert(stl.code,Int64(200))
        @Assert(stl.message,"OK")

        println("stl.toSting() : ${stl.toString()}")
        @Assert(stl.toString(),"HTTP/1.1 200 OK")
        
    }
}