// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import std.io.*
import cangjie_tpc::httpclient4cj
import cangjie_tpc::httpclient4cj.*
import std.net.*
import stdx.encoding.url.*
import std.collection.*


main() {
    let parseUrl2 = URL.parse("http://www.jd.com/index.html")
    let arr  = ArrayList<String>([httpclient4cj.Protocol.get("H2_PRIOR_KNOWLEDGE").toString()])
    let a1 = Address(parseUrl2, arr)
    let r1 = Route(a1, IPSocketAddress.parse("192.168.0.1:80"))
    let conn = ConnectionPool()
    if(conn.connectionCount() == 0 && conn.idleConnectionCount() == 0) {
       conn.connectFailed(r1)
       conn.evictAll()
    }
    return 0
}