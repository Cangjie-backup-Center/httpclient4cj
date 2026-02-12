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
public class okhttp_StatusLine_003 {

    @TestCase
    func okhttp_StatusLine_003(): Unit {
        var exc = ""
        try{
            StatusLine.parse("HTTP/1.1200 OK")
        } catch (e:Exception) {
            exc = e.message
        }
        
        @Assert(exc.contains("Unexpected status line"),true)      
    }
}