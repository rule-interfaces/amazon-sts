public import XML

extension Amazon.STS {
    public struct TrustedIdentityPropagationContext: Hashable, Sendable, XML.Coded {
        public var originIdentity: Amazon.STS.OriginIdentity?
        public var transactionContext: Amazon.STS.TransactionContext?

        public init(originIdentity: Amazon.STS.OriginIdentity? = nil, transactionContext: Amazon.STS.TransactionContext? = nil) {
            self.originIdentity = originIdentity
            self.transactionContext = transactionContext
        }
    }
}

extension Amazon.STS.TrustedIdentityPropagationContext {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    originIdentity: try XML.Member("OriginIdentity", Amazon.STS.OriginIdentity.markup).optional(in: xml),
                    transactionContext: try XML.Member("TransactionContext", Amazon.STS.TransactionContext.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("OriginIdentity", Amazon.STS.OriginIdentity.markup).write(value.originIdentity, into: &xml)
                try XML.Member("TransactionContext", Amazon.STS.TransactionContext.markup).write(value.transactionContext, into: &xml)
            }
        )
    }
}

extension Amazon.STS.TrustedIdentityPropagationContext: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "originIdentity": originIdentity.map { _ in "hidden" } as Any,
                "transactionContext": transactionContext.map { _ in "hidden" } as Any,
            ],
            displayStyle: .struct
        )
    }
}
