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
import std.fs.*

@Test
public class okhttp_cacheDirectory_001 {
    
    @TestCase
    func okhttp_cacheDirectory_001(): Unit {
        try{
            remove("./cacheDirectory")
        } catch(e:Exception){

        }
        let cache: Cache = Cache("./cacheDirectory", 10 * 1024 * 1024)
        File.create(cache.getDirectoryPath().join("test_getDirectory.txt"))
        @Assert(exists("./cacheDirectory"),true) 
    }
}