import Amazon_STS
import Amazon_STS_Test_Support
import Testing

@Suite struct `Amazon.STS.API.Laws Tests` {}

extension `Amazon.STS.API.Laws Tests` {
    static let reply =
        "<AssumeRoleResponse xmlns=\"https://sts.amazonaws.com/doc/2011-06-15/\"><AssumeRoleResult><Credentials>"
        + "<AccessKeyId>AKIAIOSFODNN7EXAMPLE</AccessKeyId><SecretAccessKey>secret</SecretAccessKey><SessionToken>token</SessionToken>"
        + "<Expiration>2026-12-26T12:00:00Z</Expiration></Credentials></AssumeRoleResult></AssumeRoleResponse>"

    @Test
    func `a user names a call type and makes the call through the public import`() async throws {
        let request = Amazon.STS.API.Request.AssumeRole(roleArn: "arn:aws:iam::123456789012:role/demo", roleSessionName: "session")
        let call: Amazon.STS.API.Call = .assumeRole(request)
        let sent = try Amazon.STS.API.router.request(for: call).content
        let sts = Amazon.STS.API(sending: { (asked: HTTP.Router.Request) async throws(Never) -> HTTP.Router.Response in
            guard asked.content == sent else { return HTTP.Router.Response(status: .notFound) }
            return HTTP.Router.Response(status: .ok, headers: [], content: Self.reply.utf8.map(Byte.init(bitPattern:)))
        })

        #expect(try Amazon.STS.API.Laws.reads(call))
        let credentials = try #require(try await sts.assumeRole(request).credentials)
        #expect(credentials.sessionToken == "token")
        #expect(credentials.expiration == .init(text: "2026-12-26T12:00:00Z"))
        #expect(credentials.expiration.value != nil)
    }
}
