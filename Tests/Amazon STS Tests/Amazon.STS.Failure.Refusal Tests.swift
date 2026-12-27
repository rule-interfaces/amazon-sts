import Amazon_STS
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import Testing

@Suite struct `Amazon.STS.Failure.Refusal Tests` {}

extension `Amazon.STS.Failure.Refusal Tests` {
    static let error =
        "<ErrorResponse xmlns=\"https://sts.amazonaws.com/doc/2011-06-15/\"><Error><Type>Sender</Type><Code>ExpiredTokenException</Code>"
        + "<Message>The token &amp; its session expired.</Message></Error><RequestId>c6104cbe</RequestId></ErrorResponse>"

    static let refused = Amazon.STS.Failure.refused(
        .badRequest,
        reason: .init(code: "ExpiredTokenException", message: "The token & its session expired.", request: "c6104cbe")
    )

    @Test
    func `a refusal holds Amazon's code, its message and the request's id`() async {
        let sts = Amazon.STS.API(sending: { _ in HTTP.Router.Response(status: .badRequest, headers: [], content: bytes(Self.error)) })

        await #expect(throws: Self.refused) { _ = try await sts.getCallerIdentity(.init()) }
    }

    @Test(arguments: ["", "<html>busy</html>", "busy"])
    func `a refusal that is not Amazon's document keeps its status alone`(body: String) async {
        let sts = Amazon.STS.API(sending: { _ in HTTP.Router.Response(status: .serviceUnavailable, headers: [], content: bytes(body)) })

        await #expect(throws: Amazon.STS.Failure.refused(.serviceUnavailable, reason: nil)) { _ = try await sts.getCallerIdentity(.init()) }
    }

    @Test
    func `a refusal is written as it is read`() throws {
        var response = HTTP.Router.Response(status: .ok, headers: [], content: nil)
        try Amazon.STS.Failure.refusal.serialize(Self.refused, into: &response)

        #expect(response.status == .badRequest)
        #expect(try Amazon.STS.Failure.refusal.parse(&response) == Self.refused)
    }
}
