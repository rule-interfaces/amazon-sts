#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_STS
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AmazonSTSContracts.API.AssumeRole.route", expected: 2) { Benchmark.consume(AmazonSTSContracts.API.AssumeRole.route) }
            Self.record("AmazonSTSContracts.API.AssumeRoleWithSAML.route", expected: 2) { Benchmark.consume(AmazonSTSContracts.API.AssumeRoleWithSAML.route) }
            Self.record("AmazonSTSContracts.API.AssumeRoleWithWebIdentity.route", expected: 2) { Benchmark.consume(AmazonSTSContracts.API.AssumeRoleWithWebIdentity.route) }
            Self.record("AmazonSTSContracts.API.AssumeRoot.route", expected: 2) { Benchmark.consume(AmazonSTSContracts.API.AssumeRoot.route) }
            Self.record("AmazonSTSContracts.API.DecodeAuthorizationMessage.route", expected: 2) { Benchmark.consume(AmazonSTSContracts.API.DecodeAuthorizationMessage.route) }
            Self.record("AmazonSTSContracts.API.GetAccessKeyInfo.route", expected: 2) { Benchmark.consume(AmazonSTSContracts.API.GetAccessKeyInfo.route) }
            Self.record("AmazonSTSContracts.API.GetCallerIdentity.route", expected: 2) { Benchmark.consume(AmazonSTSContracts.API.GetCallerIdentity.route) }
            Self.record("AmazonSTSContracts.API.GetCertificate.route", expected: 2) { Benchmark.consume(AmazonSTSContracts.API.GetCertificate.route) }
            Self.record("AmazonSTSContracts.API.GetDelegatedAccessToken.route", expected: 2) { Benchmark.consume(AmazonSTSContracts.API.GetDelegatedAccessToken.route) }
            Self.record("AmazonSTSContracts.API.GetFederationToken.route", expected: 2) { Benchmark.consume(AmazonSTSContracts.API.GetFederationToken.route) }
            Self.record("AmazonSTSContracts.API.GetScopedCredentials.route", expected: 2) { Benchmark.consume(AmazonSTSContracts.API.GetScopedCredentials.route) }
            Self.record("AmazonSTSContracts.API.GetSessionToken.route", expected: 2) { Benchmark.consume(AmazonSTSContracts.API.GetSessionToken.route) }
            Self.record("AmazonSTSContracts.API.GetTrustBundles.route", expected: 2) { Benchmark.consume(AmazonSTSContracts.API.GetTrustBundles.route) }
            Self.record("AmazonSTSContracts.API.GetWebIdentityToken.route", expected: 2) { Benchmark.consume(AmazonSTSContracts.API.GetWebIdentityToken.route) }
            Self.record("AmazonSTSContracts.API.IssueWorkloadIdentityContext.route", expected: 2) { Benchmark.consume(AmazonSTSContracts.API.IssueWorkloadIdentityContext.route) }
            Self.record("AmazonSTSContracts.API.AssumeRole.reply", expected: 5) { Benchmark.consume(AmazonSTSContracts.API.AssumeRole.reply) }
            Self.record("AmazonSTSContracts.API.AssumeRoleWithSAML.reply", expected: 5) { Benchmark.consume(AmazonSTSContracts.API.AssumeRoleWithSAML.reply) }
            Self.record("AmazonSTSContracts.API.AssumeRoleWithWebIdentity.reply", expected: 5) { Benchmark.consume(AmazonSTSContracts.API.AssumeRoleWithWebIdentity.reply) }
            Self.record("AmazonSTSContracts.API.AssumeRoot.reply", expected: 5) { Benchmark.consume(AmazonSTSContracts.API.AssumeRoot.reply) }
            Self.record("AmazonSTSContracts.API.DecodeAuthorizationMessage.reply", expected: 5) { Benchmark.consume(AmazonSTSContracts.API.DecodeAuthorizationMessage.reply) }
            Self.record("AmazonSTSContracts.API.GetAccessKeyInfo.reply", expected: 5) { Benchmark.consume(AmazonSTSContracts.API.GetAccessKeyInfo.reply) }
            Self.record("AmazonSTSContracts.API.GetCallerIdentity.reply", expected: 5) { Benchmark.consume(AmazonSTSContracts.API.GetCallerIdentity.reply) }
            Self.record("AmazonSTSContracts.API.GetCertificate.reply", expected: 5) { Benchmark.consume(AmazonSTSContracts.API.GetCertificate.reply) }
            Self.record("AmazonSTSContracts.API.GetDelegatedAccessToken.reply", expected: 5) { Benchmark.consume(AmazonSTSContracts.API.GetDelegatedAccessToken.reply) }
            Self.record("AmazonSTSContracts.API.GetFederationToken.reply", expected: 5) { Benchmark.consume(AmazonSTSContracts.API.GetFederationToken.reply) }
            Self.record("AmazonSTSContracts.API.GetScopedCredentials.reply", expected: 5) { Benchmark.consume(AmazonSTSContracts.API.GetScopedCredentials.reply) }
            Self.record("AmazonSTSContracts.API.GetSessionToken.reply", expected: 5) { Benchmark.consume(AmazonSTSContracts.API.GetSessionToken.reply) }
            Self.record("AmazonSTSContracts.API.GetTrustBundles.reply", expected: 5) { Benchmark.consume(AmazonSTSContracts.API.GetTrustBundles.reply) }
            Self.record("AmazonSTSContracts.API.GetWebIdentityToken.reply", expected: 5) { Benchmark.consume(AmazonSTSContracts.API.GetWebIdentityToken.reply) }
            Self.record("AmazonSTSContracts.API.IssueWorkloadIdentityContext.reply", expected: 5) { Benchmark.consume(AmazonSTSContracts.API.IssueWorkloadIdentityContext.reply) }
        }
    }
#endif
