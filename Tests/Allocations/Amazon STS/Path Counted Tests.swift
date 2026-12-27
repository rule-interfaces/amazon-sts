#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_STS
    import Benchmark
    import Testing

    extension Allocations {
        static let answers = Amazon.STS.API(
            assumeRole: { _ in .init() },
            assumeRoleWithSAML: { _ in .init() },
            assumeRoleWithWebIdentity: { _ in .init() },
            assumeRoot: { _ in .init() },
            decodeAuthorizationMessage: { _ in .init() },
            getAccessKeyInfo: { _ in .init() },
            getCallerIdentity: { _ in .init() },
            getCertificate: { _ in .init() },
            getDelegatedAccessToken: { _ in .init() },
            getFederationToken: { _ in .init() },
            getScopedCredentials: { _ in .init() },
            getSessionToken: { _ in .init() },
            getTrustBundles: { _ in .init() },
            getWebIdentityToken: { _ in .init() },
            issueWorkloadIdentityContext: { _ in .init(providedContext: .init(), subject: "value") }
        )

        static let path = Amazon.STS.Path(answers)

        @Test
        func `Start of the chain of calls`() {
            let answers = Self.answers
            Self.record("Amazon.STS.Path.init(_:)", expected: 0) { Benchmark.consume(Amazon.STS.Path(answers)) }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Calls of the chain`() async {
            let path = Self.path
            // CEILING: a request of many members, or one with a list, takes its memory from the heap; the others allocate nothing.
            await Self.record(
                "Amazon.STS.Path.assumeRole(roleArn:roleSessionName:policyArns:policy:durationSeconds:tags:transitiveTagKeys:externalId:serialNumber:tokenCode:sourceIdentity:providedContexts:minimumSessionTokenSize:)",
                expected: 2
            ) {
                do { Benchmark.consume(try await path.assumeRole(roleArn: "value", roleSessionName: "value")) } catch {}
            }
            await Self.record("Amazon.STS.Path.assumeRoleWithSAML(roleArn:principalArn:samlAssertion:policyArns:policy:durationSeconds:minimumSessionTokenSize:)", expected: 1) {
                do { Benchmark.consume(try await path.assumeRoleWithSAML(roleArn: "value", principalArn: "value", samlAssertion: "value")) } catch {}
            }
            await Self.record("Amazon.STS.Path.assumeRoleWithWebIdentity(roleArn:webIdentityToken:roleSessionName:providerId:policyArns:policy:durationSeconds:minimumSessionTokenSize:)", expected: 1)
            {
                do { Benchmark.consume(try await path.assumeRoleWithWebIdentity(roleArn: "value", webIdentityToken: "value")) } catch {}
            }
            await Self.record("Amazon.STS.Path.assumeRoot(targetPrincipal:taskPolicyArn:durationSeconds:minimumSessionTokenSize:)", expected: 0) {
                do { Benchmark.consume(try await path.assumeRoot(targetPrincipal: "value", taskPolicyArn: .init(arn: "arn"))) } catch {}
            }
            await Self.record("Amazon.STS.Path.decodeAuthorizationMessage(encodedMessage:)", expected: 0) {
                do { Benchmark.consume(try await path.decodeAuthorizationMessage(encodedMessage: "value")) } catch {}
            }
            await Self.record("Amazon.STS.Path.getAccessKeyInfo(accessKeyId:)", expected: 0) {
                do { Benchmark.consume(try await path.getAccessKeyInfo(accessKeyId: "value")) } catch {}
            }
            await Self.record("Amazon.STS.Path.getCallerIdentity()", expected: 0) {
                do { Benchmark.consume(try await path.getCallerIdentity()) } catch {}
            }
            await Self.record("Amazon.STS.Path.getCertificate(certificateSigningRequest:maxDurationSeconds:)", expected: 0) {
                do { Benchmark.consume(try await path.getCertificate(certificateSigningRequest: "value")) } catch {}
            }
            await Self.record("Amazon.STS.Path.getDelegatedAccessToken(tradeInToken:)", expected: 0) {
                do { Benchmark.consume(try await path.getDelegatedAccessToken(tradeInToken: "value")) } catch {}
            }
            await Self.record("Amazon.STS.Path.getFederationToken(name:policy:policyArns:durationSeconds:tags:minimumSessionTokenSize:)", expected: 1) {
                do { Benchmark.consume(try await path.getFederationToken(name: "value")) } catch {}
            }
            await Self.record("Amazon.STS.Path.getScopedCredentials(policy:durationSeconds:minimumSessionTokenSize:scopedSessionDescription:)", expected: 0) {
                do { Benchmark.consume(try await path.getScopedCredentials()) } catch {}
            }
            await Self.record("Amazon.STS.Path.getSessionToken(durationSeconds:serialNumber:tokenCode:minimumSessionTokenSize:)", expected: 0) {
                do { Benchmark.consume(try await path.getSessionToken()) } catch {}
            }
            await Self.record("Amazon.STS.Path.getTrustBundles(providerArn:)", expected: 0) {
                do { Benchmark.consume(try await path.getTrustBundles(providerArn: "value")) } catch {}
            }
            await Self.record("Amazon.STS.Path.getWebIdentityToken(audience:signingAlgorithm:durationSeconds:scope:subjectMode:tags:tokenType:)", expected: 1) {
                do { Benchmark.consume(try await path.getWebIdentityToken(audience: ["value"], signingAlgorithm: "value")) } catch {}
            }
            await Self.record("Amazon.STS.Path.issueWorkloadIdentityContext(attestationDocument:workloadIdentityTemplateArn:targetRoleArn:durationSeconds:sessionDurationSeconds:)", expected: 1) {
                do { Benchmark.consume(try await path.issueWorkloadIdentityContext(attestationDocument: "value")) } catch {}
            }
        }
    }
#endif
