public import Form

extension Amazon.STS {
    public struct TagDottedForm: Hashable, Sendable, Form.Coded {
        public var key: String
        public var value: String

        public init(key: String, value: String) {
            self.key = key
            self.value = value
        }
    }
}

extension Amazon.STS.TagDottedForm {
    public static var fields: Amazon.STS.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                Self(
                    key: try Form.Member("Key", String.fields).read(from: node),
                    value: try Form.Member("Value", String.fields).read(from: node)
                )
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                var members: [Form.Node.Member] = []
                try Form.Member("Key", String.fields).write(value.key, into: &members)
                try Form.Member("Value", String.fields).write(value.value, into: &members)
                node = Form.Node(record: members)
            }
        )
    }
}
