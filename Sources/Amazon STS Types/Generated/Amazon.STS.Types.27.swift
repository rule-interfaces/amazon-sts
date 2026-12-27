public import XML

extension Amazon.STS {
    public struct TransactionContext: Hashable, Sendable, XML.Coded {
        public var identityProvider: [String: String]?

        public init(identityProvider: [String: String]? = nil) {
            self.identityProvider = identityProvider
        }
    }
}

extension Amazon.STS.TransactionContext {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    identityProvider: try XML.Member("IdentityProvider", XML.Coder.entries("entry", key: "key", value: "value", String.markup)).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("IdentityProvider", XML.Coder.entries("entry", key: "key", value: "value", String.markup)).write(value.identityProvider, into: &xml)
            }
        )
    }
}

extension Amazon.STS.TransactionContext: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "identityProvider": identityProvider.map { _ in "hidden" } as Any
            ],
            displayStyle: .struct
        )
    }
}
