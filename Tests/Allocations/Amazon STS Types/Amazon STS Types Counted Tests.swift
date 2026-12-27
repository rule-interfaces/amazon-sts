#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_STS_Types
    import Benchmark
    import Coder
    import HTTP
    import HTTP_Router
    import HTTP_Router_Interface
    import IETF_RFC_3339
    import IETF_RFC_9110
    import Testing
    import XML

    extension Allocations {
        @Test
        func `Failure of a call`() {
            Self.record("Amazon.STS.Failure.unreachable(_:)", expected: 0) {
                Benchmark.consume(Amazon.STS.Failure.unreachable(HTTP.Router.Error.mismatch))
            }
            Self.record("Amazon.STS.Failure.unreadable(_:)", expected: 0) {
                Benchmark.consume(Amazon.STS.Failure.unreadable(.mismatch))
            }
        }

        @Test
        func `Refusal without a document`() {
            let refusal = Amazon.STS.Failure.refusal
            let refused = Amazon.STS.Failure.refused(.badRequest, reason: nil)
            Self.record("Amazon.STS.Failure.Refusal.parse(_:)", expected: 0) {
                var response = HTTP.Router.Response(status: .badRequest)
                do throws(HTTP.Router.Error) { Benchmark.consume(try refusal.parse(&response)) } catch {}
            }
            Self.record("Amazon.STS.Failure.Refusal.serialize(_:into:)", expected: 0) {
                var response = HTTP.Router.Response(status: .ok)
                do throws(HTTP.Router.Error) { try refusal.serialize(refused, into: &response) } catch {}
                Benchmark.consume(response)
            }
        }

        @Test
        func `Addresses of a region`() {
            Self.record("Amazon.STS.origin(region:)", expected: 3) { Benchmark.consume(Amazon.STS.origin()) }
            Self.record("Amazon.STS.dualStackOrigin(region:)", expected: 2) { Benchmark.consume(Amazon.STS.dualStackOrigin()) }
            Self.record("Amazon.STS.fipsOrigin(region:)", expected: 3) { Benchmark.consume(Amazon.STS.fipsOrigin()) }
            Self.record("Amazon.STS.fipsDualStackOrigin(region:)", expected: 3) { Benchmark.consume(Amazon.STS.fipsDualStackOrigin()) }
        }

        @Test
        func `Coder of a value written as text`() {
            Self.record("Amazon.STS.markup(of:)", expected: 4) {
                Benchmark.consume(Amazon.STS.markup(of: Amazon.STS.PolicyDescriptorDottedForm.self))
            }
        }

        @Test
        func `Credentials`() {
            let expiration = Coder.Text<IETF.RFC.`3339`.DateTime>(text: "2026-12-26T12:00:00Z")
            let credentials = Amazon.STS.Credentials(accessKeyId: "id", secretAccessKey: "secret", sessionToken: "token", expiration: expiration)
            Self.record("Amazon.STS.Credentials.init(accessKeyId:secretAccessKey:sessionToken:expiration:)", expected: 0) {
                Benchmark.consume(Amazon.STS.Credentials(accessKeyId: "id", secretAccessKey: "secret", sessionToken: "token", expiration: expiration))
            }
            Self.record("Amazon.STS.Credentials.customMirror", expected: 5) { Benchmark.consume(credentials.customMirror) }
        }

        @Test
        func `Mirrors that hide a value`() {
            let saml = Amazon.STS.AssumeRoleWithSAMLResponse()
            let web = Amazon.STS.AssumeRoleWithWebIdentityResponse()
            let token = Amazon.STS.GetWebIdentityTokenResponse()
            Self.record("Amazon.STS.AssumeRoleWithSAMLResponse.customMirror", expected: 6) { Benchmark.consume(saml.customMirror) }
            Self.record("Amazon.STS.AssumeRoleWithWebIdentityResponse.customMirror", expected: 6) { Benchmark.consume(web.customMirror) }
            Self.record("Amazon.STS.GetWebIdentityTokenResponse.customMirror", expected: 5) { Benchmark.consume(token.customMirror) }
        }
    }
#endif
