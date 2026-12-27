public import XML

extension Amazon.STS {
    public struct ProvidedContext: Hashable, Sendable, XML.Coded {
        public var providerArn: String?
        public var contextAssertion: String?

        public init(providerArn: String? = nil, contextAssertion: String? = nil) {
            self.providerArn = providerArn
            self.contextAssertion = contextAssertion
        }
    }
}

extension Amazon.STS.ProvidedContext {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    providerArn: try XML.Member("ProviderArn", String.markup).optional(in: xml),
                    contextAssertion: try XML.Member("ContextAssertion", String.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("ProviderArn", String.markup).write(value.providerArn, into: &xml)
                try XML.Member("ContextAssertion", String.markup).write(value.contextAssertion, into: &xml)
            }
        )
    }
}
