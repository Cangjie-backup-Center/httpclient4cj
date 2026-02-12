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
public class okhttp_RequestBody_002{

    @TestCase
    func okhttp_RequestBody_002(): Unit {
        let request: httpclient4cj.Request = httpclient4cj.Request.builder()
                                        .method("POST",body: RealRequestBody.create(MediaType.get("application/json; charset=utf-8"),""))
                                        .build()
    
        var body_Type = request.getBody().getOrThrow().contentType().getOrThrow().toString()
        println("body_Type = ${body_Type}")
        @Assert(body_Type, "application/json; charset=utf-8")
        
        var body_Length = request.getBody().getOrThrow().getContentLength()
        @Assert(body_Length, Int64(0))
        
        var str_body:Array<Byte> = Array<Byte>(0, repeat: 0)
        var body_get = request.getBody().getOrThrow().get().read(str_body)
        println("body_get = [${body_get}]")
        println("str_body = [${String.fromUtf8(str_body)}]")
        @Assert(str_body, "".toArray())

    }

}

