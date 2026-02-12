// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import cangjie_tpc::httpclient4cj
import cangjie_tpc::httpclient4cj.*
import std.time.*

main() {
    try {
    let request: httpclient4cj.Request = httpclient4cj.Request.builder()
        .method("POST").build()
    }catch(e :Exception) {
        return 0
    }
    return 1
}

