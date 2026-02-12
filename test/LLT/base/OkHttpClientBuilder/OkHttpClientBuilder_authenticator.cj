// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import std.io.*
import cangjie_tpc::httpclient4cj
import cangjie_tpc::httpclient4cj.*
import std.time.*
import std.collection.*
import std.net.*

main (){
    let client: HttpClient= HttpClient.builder()
        .followSslRedirects(false)
        .authenticator({route: Option<Route>, response: Response => Option<Request>.None}).build()
    client.getAuthenticator()
    if(client.getFollowSslRedirects() == true)  {
        return 1
    }

    return 0
}
