// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import cangjie_tpc::httpclient4cj
import cangjie_tpc::httpclient4cj.*

main (){
    let originalRequest = Request.builder().build()
    originalRequest.getUrl()
    originalRequest.getMethod()
    return 0
}
