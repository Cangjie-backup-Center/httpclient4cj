// EXEC: cjc %import-path %L %l %f --test
// EXEC: ./main
import cangjie_tpc::httpclient4cj
import cangjie_tpc::httpclient4cj.*
import stdx.encoding.url.*
import stdx.net.http.*
import std.unittest.*
import std.unittest.testmacro.*
import std.time.*

//测试domain 为 ipv6
@Test
func main1(): Unit {
    try {
        let c = CookieUtil.parse(
            URL.parse("http://[Ff00::b465:310d]/foo/bar/baz"),
            "_zap=613ed211-a464-4e70-ab4e-f9cd9fb1c273; path=foo/bar; expires=Sun, 13 Oct 2024 08:44:48 GMT; domain=Ff00::b465:310d"
        )
        println(c.getOrThrow().toSetCookieString())
        match (c) {
            case Some(_) => return
            case None => @Fail("1")
        }
    } catch (e: Exception) {
        e.printStackTrace()
        println(e)
        @Assert(e.message, "Invalid cookie domain.")
        return
    }
    @Fail("1")
}
