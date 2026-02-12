// DEPENDENCE: ./body.text
// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import cangjie_tpc::httpclient4cj
import cangjie_tpc::httpclient4cj.*
import std.fs.*
import stdx.net.http.*

main() {
    let body = RealRequestBody.create(MediaType.get("application/json"),File("./body.text",OpenMode.Read))
    let header = Header()
    header.add("test","123")
    let mu = MultipartBody.builder().
    setType(MultipartBody.FORM).
    addFormDataPart("name", "lyk").
    addFormDataPart("age", "18").
    addPart(body).
    addPart(header,body).build()
    let arr = Array<Byte>(mu.getContentLength(), repeat: 0)
    mu.get().read(arr)
    println(String.fromUtf8(arr))
    if (mu.getType().toString() == "multipart/form-data") {
        return 0
    } else {
        return 1
    }

}

