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
public class okhttp_StatusLine_006 {

    @TestCase
    func okhttp_StatusLine_006(): Unit {
        var exc = ""
        var stl = StatusLine.parse("HTTP/1.1 200")
        try{
            stl = StatusLine.parse("HTTP/1.1 200")
        } catch (e:Exception) {
            e.printStackTrace()
            exc = e.message
        }
        @Assert(exc,"")  
        println("stl.toSting() : ${stl.toString()}")
        @Assert(stl.toString(),"HTTP/1.1 200")    
    }
}