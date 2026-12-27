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
        let error = XML.Member("Error", details)
        let request = XML.Member("RequestId", String.markup)
        return .init(
            read: { (xml: XML) throws(XML.Error) in
                let (code, message) = try error.required(in: xml)
                return Self(code: code, message: message, request: try request.optional(in: xml))
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try error.write((value.code, value.message), into: &xml)
                try request.write(value.request, into: &xml)
            }
        )
    }

    static var details: XML.Coder<(code: String, message: String?)> {
        let code = XML.Member("Code", String.markup)
        let message = XML.Member("Message", String.markup)
        return .init(
            read: { (xml: XML) throws(XML.Error) in (try code.required(in: xml), try message.optional(in: xml)) },
            write: { (value: (code: String, message: String?), xml: inout XML) throws(XML.Error) in
                try code.write(value.code, into: &xml)
                try message.write(value.message, into: &xml)
            }
        )
    }
}
