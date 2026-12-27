public import Form

extension Amazon.STS {
    public struct ProvidedContextDottedForm: Hashable, Sendable, Form.Coded {
        public var providerArn: String?
        public var contextAssertion: String?

        public init(providerArn: String? = nil, contextAssertion: String? = nil) {
            self.providerArn = providerArn
            self.contextAssertion = contextAssertion
        }
    }
}

extension Amazon.STS.ProvidedContextDottedForm {
    public static var fields: Amazon.STS.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                Self(
                    providerArn: try Form.Member("ProviderArn", Form.Optional(String.fields)).read(from: node),
                    contextAssertion: try Form.Member("ContextAssertion", Form.Optional(String.fields)).read(from: node)
                )
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                var members: [Form.Node.Member] = []
                try Form.Member("ProviderArn", Form.Optional(String.fields)).write(value.providerArn, into: &members)
                try Form.Member("ContextAssertion", Form.Optional(String.fields)).write(value.contextAssertion, into: &members)
                node = Form.Node(record: members)
            }
        )
    }
}
