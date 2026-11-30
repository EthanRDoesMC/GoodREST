import GoodREST
import Foundation

struct Test: Codable, Sendable {
    let id: String
}

struct GoodTESTClient: GoodRESTClient {
    let baseURL = URL(string: "https://example.com/")!

    @GET("Test3")
    func getTest3() async throws -> Test

    struct MyInfo: Codable, Sendable {
        let id: String
        let email: String
    }

    @GET("myinfo")
    func getMyInfo() async throws -> MyInfo
}

@Client(GoodTESTClient.self)
struct syntaxtest {
    @GET("test")
    func getTest() async throws -> Test

    @GET("test2")
    func getTest2() async throws

}
