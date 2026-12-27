public import XML

extension Amazon.STS {
    public struct OriginIdentity: Hashable, Sendable, XML.Coded {
        public var subject: String?
        public var subjectType: String?
        public var issuer: String?
        public var federatedProviderArn: String?

        public init(subject: String? = nil, subjectType: String? = nil, issuer: String? = nil, federatedProviderArn: String? = nil) {
            self.subject = subject
            self.subjectType = subjectType
            self.issuer = issuer
            self.federatedProviderArn = federatedProviderArn
        }
    }
}

extension Amazon.STS.OriginIdentity {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    subject: try XML.Member("Subject", String.markup).optional(in: xml),
                    subjectType: try XML.Member("SubjectType", String.markup).optional(in: xml),
                    issuer: try XML.Member("Issuer", String.markup).optional(in: xml),
                    federatedProviderArn: try XML.Member("FederatedProviderArn", String.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Subject", String.markup).write(value.subject, into: &xml)
                try XML.Member("SubjectType", String.markup).write(value.subjectType, into: &xml)
                try XML.Member("Issuer", String.markup).write(value.issuer, into: &xml)
                try XML.Member("FederatedProviderArn", String.markup).write(value.federatedProviderArn, into: &xml)
            }
        )
    }
}

extension Amazon.STS.OriginIdentity: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "subject": subject.map { _ in "hidden" } as Any,
                "subjectType": subjectType.map { _ in "hidden" } as Any,
                "issuer": issuer.map { _ in "hidden" } as Any,
                "federatedProviderArn": federatedProviderArn as Any,
            ],
            displayStyle: .struct
        )
    }
}
