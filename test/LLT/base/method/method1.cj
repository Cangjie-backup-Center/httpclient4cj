// DEPENDENCE: ../../z_test.cj
// EXEC: cjc %import-path %L %l %f z_test.cj
// EXEC: ./main

import cangjie_tpc::httpclient4cj
import cangjie_tpc::httpclient4cj.*
import std.time.*

main() {
    let client: HttpClient = HttpClient.builder().build()
    let request: httpclient4cj.Request = httpclient4cj.Request.builder()
        .url("https://baidu.com:${portTrans(443)}")
        .method("POST", body: RealRequestBody.create(MediaType.get("application/json"), "123"))
        .build()
    let response: httpclient4cj.Response = client.newCall(request).execute()
    // println(response.getBody()?.getString() ?? "")
    println(response.getBody()?.getString().size ?? -1)
}
