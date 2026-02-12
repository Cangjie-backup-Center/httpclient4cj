// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import cangjie_tpc::httpclient4cj
import cangjie_tpc::httpclient4cj.*
import stdx.net.tls.*
import stdx.net.tls.common.*

main() {
    try {
        var cfg = TlsClientConfig()
        cfg.verifyMode = TrustAll
        let _: HttpClient = HttpClient.builder().tlsConfig(cfg).build()
    } catch (e: Exception) {
        return 1
    }
    return 0
}
