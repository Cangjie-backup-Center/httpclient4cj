// DEPENDENCE: ./body.text
// DEPENDENCE: ./gzip.text
// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import cangjie_tpc::httpclient4cj
import cangjie_tpc::httpclient4cj.*
import std.collection.*
import std.time.*
import std.runtime.*
import std.io.*
import stdx.compress.zlib.*
import std.fs.*
main() {
    var srcFile: File = File("./body.text", OpenMode.ReadWrite)
    var srcFile2: File = File("./gzip.text", OpenMode.ReadWrite)
    var cotps = CompressOutputStream(srcFile2, wrap:GzipFormat, bufLen: 4096)
    cotps.write(readToEnd(srcFile))
    cotps.flush()
    cotps.close()
    srcFile2.close()

    var srcFile3: File = File("./gzip.text", OpenMode.ReadWrite)
    var gzip = OkGzipSource(OkBuffer(srcFile3))
    let base  =  ByteBuffer()

    var gzipInt64 = gzip.read(base, 100)
    srcFile3.close()
    println("===============================")
    println(String.fromUtf8(readToEnd(base)))
}

