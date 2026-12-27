public import Form

extension Amazon.STS {
    public struct PolicyDescriptorDottedForm: Hashable, Sendable, Form.Coded {
        public var arn: String?

        public init(arn: String? = nil) {
            self.arn = arn
        }
    }
}

extension Amazon.STS.PolicyDescriptorDottedForm {
    public static var fields: Amazon.STS.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                Self(
                    arn: try Form.Member("arn", Form.Optional(String.fields)).read(from: node)
                )
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                var members: [Form.Node.Member] = []
                try Form.Member("arn", Form.Optional(String.fields)).write(value.arn, into: &members)
                node = Form.Node(record: members)
            }
        )
    }
}
