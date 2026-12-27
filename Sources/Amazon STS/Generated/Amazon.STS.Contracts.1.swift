public import Amazon_STS_Types
public import Form
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_Reply
public import HTTP_Router_XML
import IETF_RFC_9110
public import Interface
import XML

extension AmazonSTSContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            func assumeRole(_ request: AmazonSTSContracts.API.Request.AssumeRole) async throws(Amazon.STS.Failure) -> Amazon.STS.AssumeRoleResponse
            func assumeRoleWithSAML(_ request: AmazonSTSContracts.API.Request.AssumeRoleWithSAML) async throws(Amazon.STS.Failure) -> Amazon.STS.AssumeRoleWithSAMLResponse
            func assumeRoleWithWebIdentity(_ request: AmazonSTSContracts.API.Request.AssumeRoleWithWebIdentity) async throws(Amazon.STS.Failure) -> Amazon.STS.AssumeRoleWithWebIdentityResponse
            func assumeRoot(_ request: AmazonSTSContracts.API.Request.AssumeRoot) async throws(Amazon.STS.Failure) -> Amazon.STS.AssumeRootResponse
            func decodeAuthorizationMessage(_ request: AmazonSTSContracts.API.Request.DecodeAuthorizationMessage) async throws(Amazon.STS.Failure) -> Amazon.STS.DecodeAuthorizationMessageResponse
            func getAccessKeyInfo(_ request: AmazonSTSContracts.API.Request.GetAccessKeyInfo) async throws(Amazon.STS.Failure) -> Amazon.STS.GetAccessKeyInfoResponse
            func getCallerIdentity(_ request: AmazonSTSContracts.API.Request.GetCallerIdentity) async throws(Amazon.STS.Failure) -> Amazon.STS.GetCallerIdentityResponse
            func getCertificate(_ request: AmazonSTSContracts.API.Request.GetCertificate) async throws(Amazon.STS.Failure) -> Amazon.STS.GetCertificateResponse
            func getDelegatedAccessToken(_ request: AmazonSTSContracts.API.Request.GetDelegatedAccessToken) async throws(Amazon.STS.Failure) -> Amazon.STS.GetDelegatedAccessTokenResponse
            func getFederationToken(_ request: AmazonSTSContracts.API.Request.GetFederationToken) async throws(Amazon.STS.Failure) -> Amazon.STS.GetFederationTokenResponse
            func getScopedCredentials(_ request: AmazonSTSContracts.API.Request.GetScopedCredentials) async throws(Amazon.STS.Failure) -> Amazon.STS.GetScopedCredentialsResponse
            func getSessionToken(_ request: AmazonSTSContracts.API.Request.GetSessionToken) async throws(Amazon.STS.Failure) -> Amazon.STS.GetSessionTokenResponse
            func getTrustBundles(_ request: AmazonSTSContracts.API.Request.GetTrustBundles) async throws(Amazon.STS.Failure) -> Amazon.STS.GetTrustBundlesResponse
            func getWebIdentityToken(_ request: AmazonSTSContracts.API.Request.GetWebIdentityToken) async throws(Amazon.STS.Failure) -> Amazon.STS.GetWebIdentityTokenResponse
            func issueWorkloadIdentityContext(
                _ request: AmazonSTSContracts.API.Request.IssueWorkloadIdentityContext
            ) async throws(Amazon.STS.Failure) -> Amazon.STS.IssueWorkloadIdentityContextResponse
        }
    }
}

extension AmazonSTSContracts.API: HTTP.Interface {}

extension AmazonSTSContracts.API.AssumeRole: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Body.form(AmazonSTSContracts.API.Request.AssumeRole.self, in: .dotted, marks: ["Action": "AssumeRole", "Version": "2011-06-15"])
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.XML<Amazon.STS.AssumeRoleResponse>, Amazon.STS.Failure.Refusal> {
        .init(
            HTTP.Reply.XML(Amazon.STS.AssumeRoleResponse.markup, as: "AssumeRoleResult", within: XML.Tag("AssumeRoleResponse", namespace: "https://sts.amazonaws.com/doc/2011-06-15/")),
            or: Amazon.STS.Failure.refusal
        )
    }
}

extension AmazonSTSContracts.API.AssumeRoleWithSAML: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Body.form(AmazonSTSContracts.API.Request.AssumeRoleWithSAML.self, in: .dotted, marks: ["Action": "AssumeRoleWithSAML", "Version": "2011-06-15"])
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.XML<Amazon.STS.AssumeRoleWithSAMLResponse>, Amazon.STS.Failure.Refusal> {
        .init(
            HTTP.Reply.XML(
                Amazon.STS.AssumeRoleWithSAMLResponse.markup,
                as: "AssumeRoleWithSAMLResult",
                within: XML.Tag("AssumeRoleWithSAMLResponse", namespace: "https://sts.amazonaws.com/doc/2011-06-15/")
            ),
            or: Amazon.STS.Failure.refusal
        )
    }
}

extension AmazonSTSContracts.API.AssumeRoleWithWebIdentity: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Body.form(AmazonSTSContracts.API.Request.AssumeRoleWithWebIdentity.self, in: .dotted, marks: ["Action": "AssumeRoleWithWebIdentity", "Version": "2011-06-15"])
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.XML<Amazon.STS.AssumeRoleWithWebIdentityResponse>, Amazon.STS.Failure.Refusal> {
        .init(
            HTTP.Reply.XML(
                Amazon.STS.AssumeRoleWithWebIdentityResponse.markup,
                as: "AssumeRoleWithWebIdentityResult",
                within: XML.Tag("AssumeRoleWithWebIdentityResponse", namespace: "https://sts.amazonaws.com/doc/2011-06-15/")
            ),
            or: Amazon.STS.Failure.refusal
        )
    }
}

extension AmazonSTSContracts.API.AssumeRoot: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Body.form(AmazonSTSContracts.API.Request.AssumeRoot.self, in: .dotted, marks: ["Action": "AssumeRoot", "Version": "2011-06-15"])
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.XML<Amazon.STS.AssumeRootResponse>, Amazon.STS.Failure.Refusal> {
        .init(
            HTTP.Reply.XML(Amazon.STS.AssumeRootResponse.markup, as: "AssumeRootResult", within: XML.Tag("AssumeRootResponse", namespace: "https://sts.amazonaws.com/doc/2011-06-15/")),
            or: Amazon.STS.Failure.refusal
        )
    }
}

extension AmazonSTSContracts.API.DecodeAuthorizationMessage: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Body.form(AmazonSTSContracts.API.Request.DecodeAuthorizationMessage.self, in: .dotted, marks: ["Action": "DecodeAuthorizationMessage", "Version": "2011-06-15"])
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.XML<Amazon.STS.DecodeAuthorizationMessageResponse>, Amazon.STS.Failure.Refusal> {
        .init(
            HTTP.Reply.XML(
                Amazon.STS.DecodeAuthorizationMessageResponse.markup,
                as: "DecodeAuthorizationMessageResult",
                within: XML.Tag("DecodeAuthorizationMessageResponse", namespace: "https://sts.amazonaws.com/doc/2011-06-15/")
            ),
            or: Amazon.STS.Failure.refusal
        )
    }
}

extension AmazonSTSContracts.API.GetAccessKeyInfo: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Body.form(AmazonSTSContracts.API.Request.GetAccessKeyInfo.self, in: .dotted, marks: ["Action": "GetAccessKeyInfo", "Version": "2011-06-15"])
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.XML<Amazon.STS.GetAccessKeyInfoResponse>, Amazon.STS.Failure.Refusal> {
        .init(
            HTTP.Reply.XML(
                Amazon.STS.GetAccessKeyInfoResponse.markup,
                as: "GetAccessKeyInfoResult",
                within: XML.Tag("GetAccessKeyInfoResponse", namespace: "https://sts.amazonaws.com/doc/2011-06-15/")
            ),
            or: Amazon.STS.Failure.refusal
        )
    }
}

extension AmazonSTSContracts.API.GetCallerIdentity: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Body.form(AmazonSTSContracts.API.Request.GetCallerIdentity.self, in: .dotted, marks: ["Action": "GetCallerIdentity", "Version": "2011-06-15"])
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.XML<Amazon.STS.GetCallerIdentityResponse>, Amazon.STS.Failure.Refusal> {
        .init(
            HTTP.Reply.XML(
                Amazon.STS.GetCallerIdentityResponse.markup,
                as: "GetCallerIdentityResult",
                within: XML.Tag("GetCallerIdentityResponse", namespace: "https://sts.amazonaws.com/doc/2011-06-15/")
            ),
            or: Amazon.STS.Failure.refusal
        )
    }
}

extension AmazonSTSContracts.API.GetCertificate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Body.form(AmazonSTSContracts.API.Request.GetCertificate.self, in: .dotted, marks: ["Action": "GetCertificate", "Version": "2011-06-15"])
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.XML<Amazon.STS.GetCertificateResponse>, Amazon.STS.Failure.Refusal> {
        .init(
            HTTP.Reply.XML(Amazon.STS.GetCertificateResponse.markup, as: "GetCertificateResult", within: XML.Tag("GetCertificateResponse", namespace: "https://sts.amazonaws.com/doc/2011-06-15/")),
            or: Amazon.STS.Failure.refusal
        )
    }
}

extension AmazonSTSContracts.API.GetDelegatedAccessToken: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Body.form(AmazonSTSContracts.API.Request.GetDelegatedAccessToken.self, in: .dotted, marks: ["Action": "GetDelegatedAccessToken", "Version": "2011-06-15"])
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.XML<Amazon.STS.GetDelegatedAccessTokenResponse>, Amazon.STS.Failure.Refusal> {
        .init(
            HTTP.Reply.XML(
                Amazon.STS.GetDelegatedAccessTokenResponse.markup,
                as: "GetDelegatedAccessTokenResult",
                within: XML.Tag("GetDelegatedAccessTokenResponse", namespace: "https://sts.amazonaws.com/doc/2011-06-15/")
            ),
            or: Amazon.STS.Failure.refusal
        )
    }
}

extension AmazonSTSContracts.API.GetFederationToken: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Body.form(AmazonSTSContracts.API.Request.GetFederationToken.self, in: .dotted, marks: ["Action": "GetFederationToken", "Version": "2011-06-15"])
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.XML<Amazon.STS.GetFederationTokenResponse>, Amazon.STS.Failure.Refusal> {
        .init(
            HTTP.Reply.XML(
                Amazon.STS.GetFederationTokenResponse.markup,
                as: "GetFederationTokenResult",
                within: XML.Tag("GetFederationTokenResponse", namespace: "https://sts.amazonaws.com/doc/2011-06-15/")
            ),
            or: Amazon.STS.Failure.refusal
        )
    }
}

extension AmazonSTSContracts.API.GetScopedCredentials: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Body.form(AmazonSTSContracts.API.Request.GetScopedCredentials.self, in: .dotted, marks: ["Action": "GetScopedCredentials", "Version": "2011-06-15"])
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.XML<Amazon.STS.GetScopedCredentialsResponse>, Amazon.STS.Failure.Refusal> {
        .init(
            HTTP.Reply.XML(
                Amazon.STS.GetScopedCredentialsResponse.markup,
                as: "GetScopedCredentialsResult",
                within: XML.Tag("GetScopedCredentialsResponse", namespace: "https://sts.amazonaws.com/doc/2011-06-15/")
            ),
            or: Amazon.STS.Failure.refusal
        )
    }
}

extension AmazonSTSContracts.API.GetSessionToken: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Body.form(AmazonSTSContracts.API.Request.GetSessionToken.self, in: .dotted, marks: ["Action": "GetSessionToken", "Version": "2011-06-15"])
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.XML<Amazon.STS.GetSessionTokenResponse>, Amazon.STS.Failure.Refusal> {
        .init(
            HTTP.Reply.XML(Amazon.STS.GetSessionTokenResponse.markup, as: "GetSessionTokenResult", within: XML.Tag("GetSessionTokenResponse", namespace: "https://sts.amazonaws.com/doc/2011-06-15/")),
            or: Amazon.STS.Failure.refusal
        )
    }
}

extension AmazonSTSContracts.API.GetTrustBundles: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Body.form(AmazonSTSContracts.API.Request.GetTrustBundles.self, in: .dotted, marks: ["Action": "GetTrustBundles", "Version": "2011-06-15"])
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.XML<Amazon.STS.GetTrustBundlesResponse>, Amazon.STS.Failure.Refusal> {
        .init(
            HTTP.Reply.XML(Amazon.STS.GetTrustBundlesResponse.markup, as: "GetTrustBundlesResult", within: XML.Tag("GetTrustBundlesResponse", namespace: "https://sts.amazonaws.com/doc/2011-06-15/")),
            or: Amazon.STS.Failure.refusal
        )
    }
}

extension AmazonSTSContracts.API.GetWebIdentityToken: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Body.form(AmazonSTSContracts.API.Request.GetWebIdentityToken.self, in: .dotted, marks: ["Action": "GetWebIdentityToken", "Version": "2011-06-15"])
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.XML<Amazon.STS.GetWebIdentityTokenResponse>, Amazon.STS.Failure.Refusal> {
        .init(
            HTTP.Reply.XML(
                Amazon.STS.GetWebIdentityTokenResponse.markup,
                as: "GetWebIdentityTokenResult",
                within: XML.Tag("GetWebIdentityTokenResponse", namespace: "https://sts.amazonaws.com/doc/2011-06-15/")
            ),
            or: Amazon.STS.Failure.refusal
        )
    }
}

extension AmazonSTSContracts.API.IssueWorkloadIdentityContext: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Body.form(AmazonSTSContracts.API.Request.IssueWorkloadIdentityContext.self, in: .dotted, marks: ["Action": "IssueWorkloadIdentityContext", "Version": "2011-06-15"])
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.XML<Amazon.STS.IssueWorkloadIdentityContextResponse>, Amazon.STS.Failure.Refusal> {
        .init(
            HTTP.Reply.XML(
                Amazon.STS.IssueWorkloadIdentityContextResponse.markup,
                as: "IssueWorkloadIdentityContextResult",
                within: XML.Tag("IssueWorkloadIdentityContextResponse", namespace: "https://sts.amazonaws.com/doc/2011-06-15/")
            ),
            or: Amazon.STS.Failure.refusal
        )
    }
}

extension AmazonSTSContracts.API {
    public enum Request {}
}

extension AmazonSTSContracts.API.Request {
    public struct AssumeRole: Hashable, Sendable, Form.Coded {
        public var roleArn: String
        public var roleSessionName: String
        public var policyArns: [Amazon.STS.PolicyDescriptorDottedForm]?
        public var policy: String?
        public var durationSeconds: Int32?
        public var tags: [Amazon.STS.TagDottedForm]?
        public var transitiveTagKeys: [String]?
        public var externalId: String?
        public var serialNumber: String?
        public var tokenCode: String?
        public var sourceIdentity: String?
        public var providedContexts: [Amazon.STS.ProvidedContextDottedForm]?
        public var minimumSessionTokenSize: Int32?

        public init(
            roleArn: String,
            roleSessionName: String,
            policyArns: [Amazon.STS.PolicyDescriptorDottedForm]? = nil,
            policy: String? = nil,
            durationSeconds: Int32? = nil,
            tags: [Amazon.STS.TagDottedForm]? = nil,
            transitiveTagKeys: [String]? = nil,
            externalId: String? = nil,
            serialNumber: String? = nil,
            tokenCode: String? = nil,
            sourceIdentity: String? = nil,
            providedContexts: [Amazon.STS.ProvidedContextDottedForm]? = nil,
            minimumSessionTokenSize: Int32? = nil
        ) {
            self.roleArn = roleArn
            self.roleSessionName = roleSessionName
            self.policyArns = policyArns
            self.policy = policy
            self.durationSeconds = durationSeconds
            self.tags = tags
            self.transitiveTagKeys = transitiveTagKeys
            self.externalId = externalId
            self.serialNumber = serialNumber
            self.tokenCode = tokenCode
            self.sourceIdentity = sourceIdentity
            self.providedContexts = providedContexts
            self.minimumSessionTokenSize = minimumSessionTokenSize
        }
    }
}

extension AmazonSTSContracts.API.Request {
    public struct AssumeRoleWithSAML: Hashable, Sendable, Form.Coded {
        public var roleArn: String
        public var principalArn: String
        public var samlAssertion: String
        public var policyArns: [Amazon.STS.PolicyDescriptorDottedForm]?
        public var policy: String?
        public var durationSeconds: Int32?
        public var minimumSessionTokenSize: Int32?

        public init(
            roleArn: String,
            principalArn: String,
            samlAssertion: String,
            policyArns: [Amazon.STS.PolicyDescriptorDottedForm]? = nil,
            policy: String? = nil,
            durationSeconds: Int32? = nil,
            minimumSessionTokenSize: Int32? = nil
        ) {
            self.roleArn = roleArn
            self.principalArn = principalArn
            self.samlAssertion = samlAssertion
            self.policyArns = policyArns
            self.policy = policy
            self.durationSeconds = durationSeconds
            self.minimumSessionTokenSize = minimumSessionTokenSize
        }
    }
}

extension AmazonSTSContracts.API.Request {
    public struct AssumeRoleWithWebIdentity: Hashable, Sendable, Form.Coded {
        public var roleArn: String
        public var webIdentityToken: String
        public var roleSessionName: String?
        public var providerId: String?
        public var policyArns: [Amazon.STS.PolicyDescriptorDottedForm]?
        public var policy: String?
        public var durationSeconds: Int32?
        public var minimumSessionTokenSize: Int32?

        public init(
            roleArn: String,
            webIdentityToken: String,
            roleSessionName: String? = nil,
            providerId: String? = nil,
            policyArns: [Amazon.STS.PolicyDescriptorDottedForm]? = nil,
            policy: String? = nil,
            durationSeconds: Int32? = nil,
            minimumSessionTokenSize: Int32? = nil
        ) {
            self.roleArn = roleArn
            self.webIdentityToken = webIdentityToken
            self.roleSessionName = roleSessionName
            self.providerId = providerId
            self.policyArns = policyArns
            self.policy = policy
            self.durationSeconds = durationSeconds
            self.minimumSessionTokenSize = minimumSessionTokenSize
        }
    }
}

extension AmazonSTSContracts.API.Request {
    public struct AssumeRoot: Hashable, Sendable, Form.Coded {
        public var targetPrincipal: String
        public var taskPolicyArn: Amazon.STS.PolicyDescriptorDottedForm
        public var durationSeconds: Int32?
        public var minimumSessionTokenSize: Int32?

        public init(targetPrincipal: String, taskPolicyArn: Amazon.STS.PolicyDescriptorDottedForm, durationSeconds: Int32? = nil, minimumSessionTokenSize: Int32? = nil) {
            self.targetPrincipal = targetPrincipal
            self.taskPolicyArn = taskPolicyArn
            self.durationSeconds = durationSeconds
            self.minimumSessionTokenSize = minimumSessionTokenSize
        }
    }
}

extension AmazonSTSContracts.API.Request {
    public struct DecodeAuthorizationMessage: Hashable, Sendable, Form.Coded {
        public var encodedMessage: String

        public init(encodedMessage: String) {
            self.encodedMessage = encodedMessage
        }
    }
}

extension AmazonSTSContracts.API.Request {
    public struct GetAccessKeyInfo: Hashable, Sendable, Form.Coded {
        public var accessKeyId: String

        public init(accessKeyId: String) {
            self.accessKeyId = accessKeyId
        }
    }
}

extension AmazonSTSContracts.API.Request {
    public struct GetCallerIdentity: Hashable, Sendable, Form.Coded {

        public init() {
        }
    }
}

extension AmazonSTSContracts.API.Request {
    public struct GetCertificate: Hashable, Sendable, Form.Coded {
        public var certificateSigningRequest: String
        public var maxDurationSeconds: Int32?

        public init(certificateSigningRequest: String, maxDurationSeconds: Int32? = nil) {
            self.certificateSigningRequest = certificateSigningRequest
            self.maxDurationSeconds = maxDurationSeconds
        }
    }
}

extension AmazonSTSContracts.API.Request {
    public struct GetDelegatedAccessToken: Hashable, Sendable, Form.Coded {
        public var tradeInToken: String

        public init(tradeInToken: String) {
            self.tradeInToken = tradeInToken
        }
    }
}

extension AmazonSTSContracts.API.Request {
    public struct GetFederationToken: Hashable, Sendable, Form.Coded {
        public var name: String
        public var policy: String?
        public var policyArns: [Amazon.STS.PolicyDescriptorDottedForm]?
        public var durationSeconds: Int32?
        public var tags: [Amazon.STS.TagDottedForm]?
        public var minimumSessionTokenSize: Int32?

        public init(
            name: String,
            policy: String? = nil,
            policyArns: [Amazon.STS.PolicyDescriptorDottedForm]? = nil,
            durationSeconds: Int32? = nil,
            tags: [Amazon.STS.TagDottedForm]? = nil,
            minimumSessionTokenSize: Int32? = nil
        ) {
            self.name = name
            self.policy = policy
            self.policyArns = policyArns
            self.durationSeconds = durationSeconds
            self.tags = tags
            self.minimumSessionTokenSize = minimumSessionTokenSize
        }
    }
}

extension AmazonSTSContracts.API.Request {
    public struct GetScopedCredentials: Hashable, Sendable, Form.Coded {
        public var policy: String?
        public var durationSeconds: Int32?
        public var minimumSessionTokenSize: Int32?
        public var scopedSessionDescription: String?

        public init(policy: String? = nil, durationSeconds: Int32? = nil, minimumSessionTokenSize: Int32? = nil, scopedSessionDescription: String? = nil) {
            self.policy = policy
            self.durationSeconds = durationSeconds
            self.minimumSessionTokenSize = minimumSessionTokenSize
            self.scopedSessionDescription = scopedSessionDescription
        }
    }
}

extension AmazonSTSContracts.API.Request {
    public struct GetSessionToken: Hashable, Sendable, Form.Coded {
        public var durationSeconds: Int32?
        public var serialNumber: String?
        public var tokenCode: String?
        public var minimumSessionTokenSize: Int32?

        public init(durationSeconds: Int32? = nil, serialNumber: String? = nil, tokenCode: String? = nil, minimumSessionTokenSize: Int32? = nil) {
            self.durationSeconds = durationSeconds
            self.serialNumber = serialNumber
            self.tokenCode = tokenCode
            self.minimumSessionTokenSize = minimumSessionTokenSize
        }
    }
}

extension AmazonSTSContracts.API.Request {
    public struct GetTrustBundles: Hashable, Sendable, Form.Coded {
        public var providerArn: String

        public init(providerArn: String) {
            self.providerArn = providerArn
        }
    }
}

extension AmazonSTSContracts.API.Request {
    public struct GetWebIdentityToken: Hashable, Sendable, Form.Coded {
        public var audience: [String]
        public var signingAlgorithm: String
        public var durationSeconds: Int32?
        public var scope: String?
        public var subjectMode: AmazonSTSContracts.API.Request.GetWebIdentityToken.SubjectMode?
        public var tags: [Amazon.STS.TagDottedForm]?
        public var tokenType: AmazonSTSContracts.API.Request.GetWebIdentityToken.TokenType?

        public init(
            audience: [String],
            signingAlgorithm: String,
            durationSeconds: Int32? = nil,
            scope: String? = nil,
            subjectMode: AmazonSTSContracts.API.Request.GetWebIdentityToken.SubjectMode? = nil,
            tags: [Amazon.STS.TagDottedForm]? = nil,
            tokenType: AmazonSTSContracts.API.Request.GetWebIdentityToken.TokenType? = nil
        ) {
            self.audience = audience
            self.signingAlgorithm = signingAlgorithm
            self.durationSeconds = durationSeconds
            self.scope = scope
            self.subjectMode = subjectMode
            self.tags = tags
            self.tokenType = tokenType
        }
    }
}

extension AmazonSTSContracts.API.Request {
    public struct IssueWorkloadIdentityContext: Hashable, Sendable, Form.Coded {
        public var attestationDocument: String
        public var workloadIdentityTemplateArn: String?
        public var targetRoleArn: String?
        public var durationSeconds: Int32?
        public var sessionDurationSeconds: Int32?

        public init(attestationDocument: String, workloadIdentityTemplateArn: String? = nil, targetRoleArn: String? = nil, durationSeconds: Int32? = nil, sessionDurationSeconds: Int32? = nil) {
            self.attestationDocument = attestationDocument
            self.workloadIdentityTemplateArn = workloadIdentityTemplateArn
            self.targetRoleArn = targetRoleArn
            self.durationSeconds = durationSeconds
            self.sessionDurationSeconds = sessionDurationSeconds
        }
    }
}

extension AmazonSTSContracts.API.Request.AssumeRole {
    public static var fields: Amazon.STS.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                Self(
                    roleArn: try Form.Member("RoleArn", String.fields).read(from: node),
                    roleSessionName: try Form.Member("RoleSessionName", String.fields).read(from: node),
                    policyArns: try Form.Member("PolicyArns", Form.Optional(Form.Numbered(Amazon.STS.PolicyDescriptorDottedForm.fields, under: "member"))).read(from: node),
                    policy: try Form.Member("Policy", Form.Optional(String.fields)).read(from: node),
                    durationSeconds: try Form.Member("DurationSeconds", Form.Optional(Int32.fields)).read(from: node),
                    tags: try Form.Member("Tags", Form.Optional(Form.Numbered(Amazon.STS.TagDottedForm.fields, under: "member"))).read(from: node),
                    transitiveTagKeys: try Form.Member("TransitiveTagKeys", Form.Optional(Form.Numbered(String.fields, under: "member"))).read(from: node),
                    externalId: try Form.Member("ExternalId", Form.Optional(String.fields)).read(from: node),
                    serialNumber: try Form.Member("SerialNumber", Form.Optional(String.fields)).read(from: node),
                    tokenCode: try Form.Member("TokenCode", Form.Optional(String.fields)).read(from: node),
                    sourceIdentity: try Form.Member("SourceIdentity", Form.Optional(String.fields)).read(from: node),
                    providedContexts: try Form.Member("ProvidedContexts", Form.Optional(Form.Numbered(Amazon.STS.ProvidedContextDottedForm.fields, under: "member"))).read(from: node),
                    minimumSessionTokenSize: try Form.Member("MinimumSessionTokenSize", Form.Optional(Int32.fields)).read(from: node)
                )
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                var members: [Form.Node.Member] = []
                try Form.Member("RoleArn", String.fields).write(value.roleArn, into: &members)
                try Form.Member("RoleSessionName", String.fields).write(value.roleSessionName, into: &members)
                try Form.Member("PolicyArns", Form.Optional(Form.Numbered(Amazon.STS.PolicyDescriptorDottedForm.fields, under: "member"))).write(value.policyArns, into: &members)
                try Form.Member("Policy", Form.Optional(String.fields)).write(value.policy, into: &members)
                try Form.Member("DurationSeconds", Form.Optional(Int32.fields)).write(value.durationSeconds, into: &members)
                try Form.Member("Tags", Form.Optional(Form.Numbered(Amazon.STS.TagDottedForm.fields, under: "member"))).write(value.tags, into: &members)
                try Form.Member("TransitiveTagKeys", Form.Optional(Form.Numbered(String.fields, under: "member"))).write(value.transitiveTagKeys, into: &members)
                try Form.Member("ExternalId", Form.Optional(String.fields)).write(value.externalId, into: &members)
                try Form.Member("SerialNumber", Form.Optional(String.fields)).write(value.serialNumber, into: &members)
                try Form.Member("TokenCode", Form.Optional(String.fields)).write(value.tokenCode, into: &members)
                try Form.Member("SourceIdentity", Form.Optional(String.fields)).write(value.sourceIdentity, into: &members)
                try Form.Member("ProvidedContexts", Form.Optional(Form.Numbered(Amazon.STS.ProvidedContextDottedForm.fields, under: "member"))).write(value.providedContexts, into: &members)
                try Form.Member("MinimumSessionTokenSize", Form.Optional(Int32.fields)).write(value.minimumSessionTokenSize, into: &members)
                node = Form.Node(record: members)
            }
        )
    }
}

extension AmazonSTSContracts.API.Request.AssumeRoleWithSAML {
    public static var fields: Amazon.STS.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                Self(
                    roleArn: try Form.Member("RoleArn", String.fields).read(from: node),
                    principalArn: try Form.Member("PrincipalArn", String.fields).read(from: node),
                    samlAssertion: try Form.Member("SAMLAssertion", String.fields).read(from: node),
                    policyArns: try Form.Member("PolicyArns", Form.Optional(Form.Numbered(Amazon.STS.PolicyDescriptorDottedForm.fields, under: "member"))).read(from: node),
                    policy: try Form.Member("Policy", Form.Optional(String.fields)).read(from: node),
                    durationSeconds: try Form.Member("DurationSeconds", Form.Optional(Int32.fields)).read(from: node),
                    minimumSessionTokenSize: try Form.Member("MinimumSessionTokenSize", Form.Optional(Int32.fields)).read(from: node)
                )
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                var members: [Form.Node.Member] = []
                try Form.Member("RoleArn", String.fields).write(value.roleArn, into: &members)
                try Form.Member("PrincipalArn", String.fields).write(value.principalArn, into: &members)
                try Form.Member("SAMLAssertion", String.fields).write(value.samlAssertion, into: &members)
                try Form.Member("PolicyArns", Form.Optional(Form.Numbered(Amazon.STS.PolicyDescriptorDottedForm.fields, under: "member"))).write(value.policyArns, into: &members)
                try Form.Member("Policy", Form.Optional(String.fields)).write(value.policy, into: &members)
                try Form.Member("DurationSeconds", Form.Optional(Int32.fields)).write(value.durationSeconds, into: &members)
                try Form.Member("MinimumSessionTokenSize", Form.Optional(Int32.fields)).write(value.minimumSessionTokenSize, into: &members)
                node = Form.Node(record: members)
            }
        )
    }
}

extension AmazonSTSContracts.API.Request.AssumeRoleWithSAML: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "roleArn": roleArn as Any,
                "principalArn": principalArn as Any,
                "samlAssertion": "hidden",
                "policyArns": policyArns as Any,
                "policy": policy as Any,
                "durationSeconds": durationSeconds as Any,
                "minimumSessionTokenSize": minimumSessionTokenSize as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension AmazonSTSContracts.API.Request.AssumeRoleWithWebIdentity {
    public static var fields: Amazon.STS.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                Self(
                    roleArn: try Form.Member("RoleArn", String.fields).read(from: node),
                    webIdentityToken: try Form.Member("WebIdentityToken", String.fields).read(from: node),
                    roleSessionName: try Form.Member("RoleSessionName", Form.Optional(String.fields)).read(from: node),
                    providerId: try Form.Member("ProviderId", Form.Optional(String.fields)).read(from: node),
                    policyArns: try Form.Member("PolicyArns", Form.Optional(Form.Numbered(Amazon.STS.PolicyDescriptorDottedForm.fields, under: "member"))).read(from: node),
                    policy: try Form.Member("Policy", Form.Optional(String.fields)).read(from: node),
                    durationSeconds: try Form.Member("DurationSeconds", Form.Optional(Int32.fields)).read(from: node),
                    minimumSessionTokenSize: try Form.Member("MinimumSessionTokenSize", Form.Optional(Int32.fields)).read(from: node)
                )
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                var members: [Form.Node.Member] = []
                try Form.Member("RoleArn", String.fields).write(value.roleArn, into: &members)
                try Form.Member("RoleSessionName", Form.Optional(String.fields)).write(value.roleSessionName, into: &members)
                try Form.Member("WebIdentityToken", String.fields).write(value.webIdentityToken, into: &members)
                try Form.Member("ProviderId", Form.Optional(String.fields)).write(value.providerId, into: &members)
                try Form.Member("PolicyArns", Form.Optional(Form.Numbered(Amazon.STS.PolicyDescriptorDottedForm.fields, under: "member"))).write(value.policyArns, into: &members)
                try Form.Member("Policy", Form.Optional(String.fields)).write(value.policy, into: &members)
                try Form.Member("DurationSeconds", Form.Optional(Int32.fields)).write(value.durationSeconds, into: &members)
                try Form.Member("MinimumSessionTokenSize", Form.Optional(Int32.fields)).write(value.minimumSessionTokenSize, into: &members)
                node = Form.Node(record: members)
            }
        )
    }
}

extension AmazonSTSContracts.API.Request.AssumeRoleWithWebIdentity: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "roleArn": roleArn as Any,
                "webIdentityToken": "hidden",
                "roleSessionName": roleSessionName as Any,
                "providerId": providerId as Any,
                "policyArns": policyArns as Any,
                "policy": policy as Any,
                "durationSeconds": durationSeconds as Any,
                "minimumSessionTokenSize": minimumSessionTokenSize as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension AmazonSTSContracts.API.Request.AssumeRoot {
    public static var fields: Amazon.STS.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                Self(
                    targetPrincipal: try Form.Member("TargetPrincipal", String.fields).read(from: node),
                    taskPolicyArn: try Form.Member("TaskPolicyArn", Amazon.STS.PolicyDescriptorDottedForm.fields).read(from: node),
                    durationSeconds: try Form.Member("DurationSeconds", Form.Optional(Int32.fields)).read(from: node),
                    minimumSessionTokenSize: try Form.Member("MinimumSessionTokenSize", Form.Optional(Int32.fields)).read(from: node)
                )
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                var members: [Form.Node.Member] = []
                try Form.Member("TargetPrincipal", String.fields).write(value.targetPrincipal, into: &members)
                try Form.Member("TaskPolicyArn", Amazon.STS.PolicyDescriptorDottedForm.fields).write(value.taskPolicyArn, into: &members)
                try Form.Member("DurationSeconds", Form.Optional(Int32.fields)).write(value.durationSeconds, into: &members)
                try Form.Member("MinimumSessionTokenSize", Form.Optional(Int32.fields)).write(value.minimumSessionTokenSize, into: &members)
                node = Form.Node(record: members)
            }
        )
    }
}

extension AmazonSTSContracts.API.Request.DecodeAuthorizationMessage {
    public static var fields: Amazon.STS.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                Self(
                    encodedMessage: try Form.Member("EncodedMessage", String.fields).read(from: node)
                )
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                var members: [Form.Node.Member] = []
                try Form.Member("EncodedMessage", String.fields).write(value.encodedMessage, into: &members)
                node = Form.Node(record: members)
            }
        )
    }
}

extension AmazonSTSContracts.API.Request.GetAccessKeyInfo {
    public static var fields: Amazon.STS.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                Self(
                    accessKeyId: try Form.Member("AccessKeyId", String.fields).read(from: node)
                )
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                var members: [Form.Node.Member] = []
                try Form.Member("AccessKeyId", String.fields).write(value.accessKeyId, into: &members)
                node = Form.Node(record: members)
            }
        )
    }
}

extension AmazonSTSContracts.API.Request.GetCallerIdentity {
    public static var fields: Amazon.STS.Choices<Self> {
        .init(
            read: { (_: Form.Node) throws(Form.Error) in
                Self()
            },
            write: { (_: Self, node: inout Form.Node) throws(Form.Error) in
                let members: [Form.Node.Member] = []
                node = Form.Node(record: members)
            }
        )
    }
}

extension AmazonSTSContracts.API.Request.GetCertificate {
    public static var fields: Amazon.STS.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                Self(
                    certificateSigningRequest: try Form.Member("CertificateSigningRequest", String.fields).read(from: node),
                    maxDurationSeconds: try Form.Member("MaxDurationSeconds", Form.Optional(Int32.fields)).read(from: node)
                )
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                var members: [Form.Node.Member] = []
                try Form.Member("CertificateSigningRequest", String.fields).write(value.certificateSigningRequest, into: &members)
                try Form.Member("MaxDurationSeconds", Form.Optional(Int32.fields)).write(value.maxDurationSeconds, into: &members)
                node = Form.Node(record: members)
            }
        )
    }
}

extension AmazonSTSContracts.API.Request.GetDelegatedAccessToken {
    public static var fields: Amazon.STS.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                Self(
                    tradeInToken: try Form.Member("TradeInToken", String.fields).read(from: node)
                )
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                var members: [Form.Node.Member] = []
                try Form.Member("TradeInToken", String.fields).write(value.tradeInToken, into: &members)
                node = Form.Node(record: members)
            }
        )
    }
}

extension AmazonSTSContracts.API.Request.GetDelegatedAccessToken: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "tradeInToken": "hidden"
            ],
            displayStyle: .struct
        )
    }
}

extension AmazonSTSContracts.API.Request.GetFederationToken {
    public static var fields: Amazon.STS.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                Self(
                    name: try Form.Member("Name", String.fields).read(from: node),
                    policy: try Form.Member("Policy", Form.Optional(String.fields)).read(from: node),
                    policyArns: try Form.Member("PolicyArns", Form.Optional(Form.Numbered(Amazon.STS.PolicyDescriptorDottedForm.fields, under: "member"))).read(from: node),
                    durationSeconds: try Form.Member("DurationSeconds", Form.Optional(Int32.fields)).read(from: node),
                    tags: try Form.Member("Tags", Form.Optional(Form.Numbered(Amazon.STS.TagDottedForm.fields, under: "member"))).read(from: node),
                    minimumSessionTokenSize: try Form.Member("MinimumSessionTokenSize", Form.Optional(Int32.fields)).read(from: node)
                )
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                var members: [Form.Node.Member] = []
                try Form.Member("Name", String.fields).write(value.name, into: &members)
                try Form.Member("Policy", Form.Optional(String.fields)).write(value.policy, into: &members)
                try Form.Member("PolicyArns", Form.Optional(Form.Numbered(Amazon.STS.PolicyDescriptorDottedForm.fields, under: "member"))).write(value.policyArns, into: &members)
                try Form.Member("DurationSeconds", Form.Optional(Int32.fields)).write(value.durationSeconds, into: &members)
                try Form.Member("Tags", Form.Optional(Form.Numbered(Amazon.STS.TagDottedForm.fields, under: "member"))).write(value.tags, into: &members)
                try Form.Member("MinimumSessionTokenSize", Form.Optional(Int32.fields)).write(value.minimumSessionTokenSize, into: &members)
                node = Form.Node(record: members)
            }
        )
    }
}

extension AmazonSTSContracts.API.Request.GetScopedCredentials {
    public static var fields: Amazon.STS.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                Self(
                    policy: try Form.Member("Policy", Form.Optional(String.fields)).read(from: node),
                    durationSeconds: try Form.Member("DurationSeconds", Form.Optional(Int32.fields)).read(from: node),
                    minimumSessionTokenSize: try Form.Member("MinimumSessionTokenSize", Form.Optional(Int32.fields)).read(from: node),
                    scopedSessionDescription: try Form.Member("ScopedSessionDescription", Form.Optional(String.fields)).read(from: node)
                )
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                var members: [Form.Node.Member] = []
                try Form.Member("Policy", Form.Optional(String.fields)).write(value.policy, into: &members)
                try Form.Member("DurationSeconds", Form.Optional(Int32.fields)).write(value.durationSeconds, into: &members)
                try Form.Member("MinimumSessionTokenSize", Form.Optional(Int32.fields)).write(value.minimumSessionTokenSize, into: &members)
                try Form.Member("ScopedSessionDescription", Form.Optional(String.fields)).write(value.scopedSessionDescription, into: &members)
                node = Form.Node(record: members)
            }
        )
    }
}

extension AmazonSTSContracts.API.Request.GetSessionToken {
    public static var fields: Amazon.STS.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                Self(
                    durationSeconds: try Form.Member("DurationSeconds", Form.Optional(Int32.fields)).read(from: node),
                    serialNumber: try Form.Member("SerialNumber", Form.Optional(String.fields)).read(from: node),
                    tokenCode: try Form.Member("TokenCode", Form.Optional(String.fields)).read(from: node),
                    minimumSessionTokenSize: try Form.Member("MinimumSessionTokenSize", Form.Optional(Int32.fields)).read(from: node)
                )
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                var members: [Form.Node.Member] = []
                try Form.Member("DurationSeconds", Form.Optional(Int32.fields)).write(value.durationSeconds, into: &members)
                try Form.Member("SerialNumber", Form.Optional(String.fields)).write(value.serialNumber, into: &members)
                try Form.Member("TokenCode", Form.Optional(String.fields)).write(value.tokenCode, into: &members)
                try Form.Member("MinimumSessionTokenSize", Form.Optional(Int32.fields)).write(value.minimumSessionTokenSize, into: &members)
                node = Form.Node(record: members)
            }
        )
    }
}

extension AmazonSTSContracts.API.Request.GetTrustBundles {
    public static var fields: Amazon.STS.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                Self(
                    providerArn: try Form.Member("ProviderArn", String.fields).read(from: node)
                )
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                var members: [Form.Node.Member] = []
                try Form.Member("ProviderArn", String.fields).write(value.providerArn, into: &members)
                node = Form.Node(record: members)
            }
        )
    }
}

extension AmazonSTSContracts.API.Request.GetWebIdentityToken.SubjectMode {
    public var description: String { rawValue }
}

extension AmazonSTSContracts.API.Request.GetWebIdentityToken.TokenType {
    public var description: String { rawValue }
}

extension AmazonSTSContracts.API.Request.GetWebIdentityToken {
    public static var fields: Amazon.STS.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                Self(
                    audience: try Form.Member("Audience", Form.Numbered(String.fields, under: "member")).read(from: node),
                    signingAlgorithm: try Form.Member("SigningAlgorithm", String.fields).read(from: node),
                    durationSeconds: try Form.Member("DurationSeconds", Form.Optional(Int32.fields)).read(from: node),
                    scope: try Form.Member("Scope", Form.Optional(String.fields)).read(from: node),
                    subjectMode: try Form.Member("SubjectMode", Form.Optional(AmazonSTSContracts.API.Request.GetWebIdentityToken.SubjectMode.fields)).read(from: node),
                    tags: try Form.Member("Tags", Form.Optional(Form.Numbered(Amazon.STS.TagDottedForm.fields, under: "member"))).read(from: node),
                    tokenType: try Form.Member("TokenType", Form.Optional(AmazonSTSContracts.API.Request.GetWebIdentityToken.TokenType.fields)).read(from: node)
                )
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                var members: [Form.Node.Member] = []
                try Form.Member("Audience", Form.Numbered(String.fields, under: "member")).write(value.audience, into: &members)
                try Form.Member("DurationSeconds", Form.Optional(Int32.fields)).write(value.durationSeconds, into: &members)
                try Form.Member("SigningAlgorithm", String.fields).write(value.signingAlgorithm, into: &members)
                try Form.Member("Scope", Form.Optional(String.fields)).write(value.scope, into: &members)
                try Form.Member("SubjectMode", Form.Optional(AmazonSTSContracts.API.Request.GetWebIdentityToken.SubjectMode.fields)).write(value.subjectMode, into: &members)
                try Form.Member("Tags", Form.Optional(Form.Numbered(Amazon.STS.TagDottedForm.fields, under: "member"))).write(value.tags, into: &members)
                try Form.Member("TokenType", Form.Optional(AmazonSTSContracts.API.Request.GetWebIdentityToken.TokenType.fields)).write(value.tokenType, into: &members)
                node = Form.Node(record: members)
            }
        )
    }
}

extension AmazonSTSContracts.API.Request.GetWebIdentityToken {
    public enum SubjectMode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case awsIdentity = "AWSIdentity"
        case originIdentity = "OriginIdentity"
    }
}

extension AmazonSTSContracts.API.Request.GetWebIdentityToken {
    public enum TokenType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case awsIdentity = "AWSIdentity"
        case jwtSvid = "JWT_SVID"
    }
}

extension AmazonSTSContracts.API.Request.IssueWorkloadIdentityContext {
    public static var fields: Amazon.STS.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                Self(
                    attestationDocument: try Form.Member("AttestationDocument", String.fields).read(from: node),
                    workloadIdentityTemplateArn: try Form.Member("WorkloadIdentityTemplateArn", Form.Optional(String.fields)).read(from: node),
                    targetRoleArn: try Form.Member("TargetRoleArn", Form.Optional(String.fields)).read(from: node),
                    durationSeconds: try Form.Member("DurationSeconds", Form.Optional(Int32.fields)).read(from: node),
                    sessionDurationSeconds: try Form.Member("SessionDurationSeconds", Form.Optional(Int32.fields)).read(from: node)
                )
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                var members: [Form.Node.Member] = []
                try Form.Member("WorkloadIdentityTemplateArn", Form.Optional(String.fields)).write(value.workloadIdentityTemplateArn, into: &members)
                try Form.Member("AttestationDocument", String.fields).write(value.attestationDocument, into: &members)
                try Form.Member("TargetRoleArn", Form.Optional(String.fields)).write(value.targetRoleArn, into: &members)
                try Form.Member("DurationSeconds", Form.Optional(Int32.fields)).write(value.durationSeconds, into: &members)
                try Form.Member("SessionDurationSeconds", Form.Optional(Int32.fields)).write(value.sessionDurationSeconds, into: &members)
                node = Form.Node(record: members)
            }
        )
    }
}
