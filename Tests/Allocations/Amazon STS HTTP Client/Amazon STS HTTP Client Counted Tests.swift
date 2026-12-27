#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_STS
    import Amazon_STS_HTTP_Client
    import Amazon_Signature
    import Benchmark
    import HTTP
    import HTTP_Client
    import IETF_RFC_9110
    import Testing

    extension Allocations {
        @Test
        func `Client that signs`() {
            let network = HTTP.Client { _ throws(HTTP.Client.Error) in
                IETF.RFC.`9110`.Message.Response(status: .ok, headers: [], content: [])
            }
            let credential = Amazon.Signature.Credential(id: "id", secret: "secret")
            Self.record("Amazon.STS.client(credential:region:now:over:)", expected: 19) {
                Benchmark.consume(Amazon.STS.client(credential: credential, region: "eu-west-1", now: { 0 }, over: network))
            }
            Self.record("Amazon.STS.client(region:over:)", expected: 13) {
                Benchmark.consume(Amazon.STS.client(region: "eu-west-1", over: network))
            }
        }
    }
#endif
