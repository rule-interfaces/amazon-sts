#if HTTPClient
    import Amazon_STS
    import Amazon_STS_HTTP_Client
    import Amazon_Signature
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import HTTP_Router_Interface
    import IETF_RFC_9110
    import Synchronization
    import Testing

    @Suite struct `Amazon.STS Tests` {}

    extension `Amazon.STS Tests` {
        static let reply =
            "<GetCallerIdentityResponse xmlns=\"https://sts.amazonaws.com/doc/2011-06-15/\"><GetCallerIdentityResult>"
            + "<UserId>AIDA</UserId><Account>123456789012</Account><Arn>arn:aws:iam::123456789012:user/Alice</Arn>"
            + "</GetCallerIdentityResult></GetCallerIdentityResponse>"

        static func asked(by client: (HTTP.Client) -> HTTP.Client) async throws -> (HTTP.Router.Request, Amazon.STS.GetCallerIdentityResponse) {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return HTTP.Router.Response(status: .ok, headers: [], content: bytes(Self.reply))
            }
            let sts = Amazon.STS.API(over: client(network))
            let identity = try await sts.getCallerIdentity(.init())
            return (try #require(asked.withLock { $0.first }), identity)
        }

        @Test
        func `a call goes to its region's address, signed for that region and for STS`() async throws {
            let credential = Amazon.Signature.Credential(id: "AKIDEXAMPLE", secret: "wJalrXUtnFEMI/K7MDENG+bPxRfiCYEXAMPLEKEY", token: "session")
            let (request, identity) = try await Self.asked { Amazon.STS.client(credential: credential, region: "eu-west-1", now: { 1_440_938_160 }, over: $0) }

            #expect(request.method == .post)
            #expect(request.target.reference == "https://sts.eu-west-1.amazonaws.com/")
            #expect(request.headers[.contentType].first?.text == "application/x-www-form-urlencoded")
            #expect(request.headers[.init(unchecked: "x-amz-date")].first?.text == "20150830T123600Z")
            #expect(request.headers[.init(unchecked: "x-amz-security-token")].first?.text == "session")
            let authorization = try #require(request.headers[.authorization].first?.text)
            #expect(authorization.hasPrefix("AWS4-HMAC-SHA256 Credential=AKIDEXAMPLE/20150830/eu-west-1/sts/aws4_request, "))
            #expect(text(request.content) == "Action=GetCallerIdentity&Version=2011-06-15")
            #expect(identity == .init(userId: "AIDA", account: "123456789012", arn: "arn:aws:iam::123456789012:user/Alice"))
        }

        @Test
        func `a client without a credential signs nothing, as a call with a web identity needs`() async throws {
            let (request, _) = try await Self.asked { Amazon.STS.client(region: "us-east-1", over: $0) }

            #expect(request.target.reference == "https://sts.us-east-1.amazonaws.com/")
            #expect(request.headers[.authorization].isEmpty)
        }
    }
#endif
