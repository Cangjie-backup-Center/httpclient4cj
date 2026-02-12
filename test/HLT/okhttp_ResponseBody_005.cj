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
public class okhttp_ResponseBody_005{


    @TestCase //ResponseBody.init() ContentLength = ResponseBody长度
    func okhttp_ResponseBody_005(): Unit {
        let arr = ByteBuffer()
        arr.write("hello".toArray())
        var inputStream: InputStream = arr
        var source :OkBuffer = OkBuffer(inputStream)
        var response_body : ResponseBody = ResponseBody("text/plain; charset=utf-8",5,source)

        var str = response_body.getString()
        println("response_body =${str}")

        @Assert(str, "hello")

    }
}