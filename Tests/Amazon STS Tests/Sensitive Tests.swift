import Amazon_STS
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import Testing

@Suite struct `Sensitive Tests` {}

extension `Sensitive Tests` {
    static let secret = "hunter2"

    static let credentials =
        "<Credentials><AccessKeyId>AKIAIOSFODNN7EXAMPLE</AccessKeyId><SecretAccessKey>\(secret)</SecretAccessKey>"
        + "<SessionToken>token</SessionToken><Expiration>2026-12-26T12:00:00Z</Expiration></Credentials>"

    static func answered(_ operation: String, _ result: String) -> Amazon.STS.API {
        let body =
            "<\(operation)Response xmlns=\"https://sts.amazonaws.com/doc/2011-06-15/\"><\(operation)Result>\(result)</\(operation)Result></\(operation)Response>"
        return Amazon.STS.API(sending: { _ in HTTP.Router.Response(status: .ok, headers: [], content: bytes(body)) })
    }

    static func expectHidden(_ value: Any, _ location: SourceLocation = #_sourceLocation) {
        for text in printed(value) {
            #expect(!text.contains(secret), sourceLocation: location)
            #expect(text.contains("hidden"), sourceLocation: location)
        }
    }

    @Test
    func `a request that holds a token or an assertion prints none of it`() {
        let calls: [Amazon.STS.API.Call] = [
            .assumeRoleWithSAML(.init(roleArn: "demo", principalArn: "arn", samlAssertion: Self.secret)),
            .assumeRoleWithWebIdentity(.init(roleArn: "demo", webIdentityToken: Self.secret, roleSessionName: "session")),
            .getDelegatedAccessToken(.init(tradeInToken: Self.secret)),
        ]
        for call in calls { Self.expectHidden(call) }
    }

    @Test
    func `a reply that holds credentials gives the secret key, and prints none of it`() async throws {
        let role = try await Self.answered("AssumeRole", Self.credentials).assumeRole(.init(roleArn: "demo", roleSessionName: "session"))
        #expect(role.credentials?.secretAccessKey == Self.secret)
        Self.expectHidden(role)

        let session = try await Self.answered("GetSessionToken", Self.credentials).getSessionToken(.init())
        #expect(session.credentials?.secretAccessKey == Self.secret)
        Self.expectHidden(session)
    }

    @Test
    func `a reply that holds a web identity token gives it, and prints none of it`() async throws {
        let sts = Self.answered("GetWebIdentityToken", "<WebIdentityToken>\(Self.secret)</WebIdentityToken>")
        let token = try await sts.getWebIdentityToken(.init(audience: ["demo"], signingAlgorithm: "RS256"))
        #expect(token.webIdentityToken == Self.secret)
        Self.expectHidden(token)
    }

    @Test
    func `the identity behind a role prints none of its words`() async throws {
        let origin = "<OriginIdentity><Subject>\(Self.secret)</Subject><SubjectType>\(Self.secret)</SubjectType><Issuer>\(Self.secret)</Issuer></OriginIdentity>"
        let context = "<TrustedIdentityPropagationContext>\(origin)</TrustedIdentityPropagationContext>"
        let sts = Self.answered("AssumeRoleWithWebIdentity", context)
        let role = try await sts.assumeRoleWithWebIdentity(.init(roleArn: "demo", webIdentityToken: "token", roleSessionName: "session"))
        let identity = try #require(role.trustedIdentityPropagationContext?.originIdentity)
        #expect(identity.subject == Self.secret)
        Self.expectHidden(role)
        Self.expectHidden(identity)
    }

    @Test
    func `a reply that cannot be read throws a failure without its words`() async {
        let unreadable = Self.credentials.replacing("AccessKeyId", with: "Other")
        let sts = Self.answered("GetSessionToken", unreadable)
        do throws(Amazon.STS.Failure) {
            _ = try await sts.getSessionToken(.init())
            Issue.record("the reply was read")
        } catch {
            #expect(error == .unreadable)
            for text in printed(error) { #expect(!text.contains(Self.secret)) }
        }
    }
}
