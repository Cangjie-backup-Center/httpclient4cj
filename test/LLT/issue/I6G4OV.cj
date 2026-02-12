// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import cangjie_tpc::httpclient4cj
import cangjie_tpc::httpclient4cj.*
import std.io.*
main() {
   var byteArrayStream = ByteBuffer(10)
   var okbuffer = OkBuffer(byteArrayStream)
   byteArrayStream.write("华为\n中国".toArray())
   try{
       okbuffer.readUtf8LineStrict(10)
   } catch (e:Exception){
        return 0
   }
   return 1
}

