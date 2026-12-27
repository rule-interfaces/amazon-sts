public import XML

extension Amazon.STS {
    public struct DecodeAuthorizationMessageResponse: Hashable, Sendable, XML.Coded {
        public var decodedMessage: String?

        public init(decodedMessage: String? = nil) {
            self.decodedMessage = decodedMessage
        }
    }
}

extension Amazon.STS.DecodeAuthorizationMessageResponse {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    decodedMessage: try XML.Member("DecodedMessage", String.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("DecodedMessage", String.markup).write(value.decodedMessage, into: &xml)
            }
        )
    }
}
