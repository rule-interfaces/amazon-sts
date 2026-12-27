public import XML

extension Amazon.STS {
    public struct ScopedSession: Hashable, Sendable, XML.Coded {
        public var scopedSessionId: String
        public var arn: String

        public init(scopedSessionId: String, arn: String) {
            self.scopedSessionId = scopedSessionId
            self.arn = arn
        }
    }
}

extension Amazon.STS.ScopedSession {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    scopedSessionId: try XML.Member("ScopedSessionId", String.markup).required(in: xml),
                    arn: try XML.Member("Arn", String.markup).required(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("ScopedSessionId", String.markup).write(value.scopedSessionId, into: &xml)
                try XML.Member("Arn", String.markup).write(value.arn, into: &xml)
            }
        )
    }
}
