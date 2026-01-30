// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import httpclient4cj
import httpclient4cj.*
import stdx.net.http.*
import std.collection.*
import stdx.encoding.url.*
import stdx.net.tls.*

//不支持http1.0
main (){
    try{
        let client = HttpClient.builder()
        .protocols(ArrayList<String>([httpclient4cj.Protocol.get("HTTP/1.0").toString()])).build()
    }catch (e:Exception) {
        return 0
    }
    return 1
}