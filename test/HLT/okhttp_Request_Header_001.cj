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
public class okhttp_Request_Header_001{

    @TestCase
    func okhttp_Request_Header_001(): Unit {
        let url : URL = URL.parse("http://127.0.0.1:1105/1234")
        let header: Header = Header()
        header.add("content-type", "application/json") 
        header.add("content-type2", "application2/json")
        let request: httpclient4cj.Request = httpclient4cj.Request.builder()
                                        .url(url)
                                        .method("GET")
                                        .header(header)
                                        .build()
        @Assert(request.getHeader("content-type").getOrThrow(), "application/json")
        @Assert(request.getHeader("content-type2").getOrThrow(), "application2/json")
    }

}

