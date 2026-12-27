public import XML

extension Amazon.STS.Failure {
    @frozen public struct Reason: Hashable, Sendable {
        public let code: String
        public let message: String?
        public let request: String?

        public init(code: String, message: String? = nil, request: String? = nil) {
            self.code = code
            self.message = message
            self.request = request
        }
    }
}

extension Amazon.STS.Failure.Reason: XML.Coded {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                let (code, message) = try XML.Member("Error", details).required(in: xml)
                return Self(code: code, message: message, request: try XML.Member("RequestId", String.markup).optional(in: xml))
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Error", details).write((value.code, value.message), into: &xml)
                try XML.Member("RequestId", String.markup).write(value.request, into: &xml)
            }
        )
    }

    static var details: XML.Coder<(code: String, message: String?)> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                (try XML.Member("Code", String.markup).required(in: xml), try XML.Member("Message", String.markup).optional(in: xml))
            },
            write: { (value: (code: String, message: String?), xml: inout XML) throws(XML.Error) in
                try XML.Member("Code", String.markup).write(value.code, into: &xml)
                try XML.Member("Message", String.markup).write(value.message, into: &xml)
            }
        )
    }
}
