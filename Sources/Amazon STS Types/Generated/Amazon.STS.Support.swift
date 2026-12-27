public import Form
public import XML

extension Amazon.STS {
    public static func origin(region: String = "us-east-1") -> String {
        "https://sts.\(region).amazonaws.com"
    }

    public static func dualStackOrigin(region: String = "us-east-1") -> String {
        "https://sts.\(region).api.aws"
    }

    public static func fipsOrigin(region: String = "us-east-1") -> String {
        "https://sts-fips.\(region).amazonaws.com"
    }

    public static func fipsDualStackOrigin(region: String = "us-east-1") -> String {
        "https://sts-fips.\(region).api.aws"
    }
}

extension Amazon.STS {
    public static func markup<Value: Form.Coded & Sendable>(of _: Value.Type) -> XML.Coder<Value> {
        .init(
            text: { (text: String) throws(XML.Error) in
                var node = Form.Node.value(text)
                do throws(Form.Error) {
                    return try Value.fields.parse(&node)
                } catch {
                    throw .typeMismatch(expected: "\(Value.self)", got: text)
                }
            },
            write: { (value: Value) throws(XML.Error) in
                var node = Form.Node.empty
                do throws(Form.Error) {
                    try Value.fields.serialize(value, into: &node)
                } catch {
                    throw .typeMismatch(expected: "\(Value.self)", got: "a value that has no text")
                }
                guard case .value(let text) = node else { return "" }
                return text
            }
        )
    }
}

extension Amazon.STS {
    public struct Choices<Output>: Sendable {
        let read: @Sendable (Form.Node) throws(Form.Error) -> Output
        let write: @Sendable (Output, inout Form.Node) throws(Form.Error) -> Void

        public init(
            read: @escaping @Sendable (Form.Node) throws(Form.Error) -> Output,
            write: @escaping @Sendable (Output, inout Form.Node) throws(Form.Error) -> Void
        ) {
            self.read = read
            self.write = write
        }
    }
}

extension Amazon.STS.Choices: Form.Coding {
    public typealias Input = Form.Node
    public typealias Buffer = Form.Node
    public typealias Failure = Form.Error

    public func parse(_ input: inout Form.Node) throws(Form.Error) -> Output { try read(input) }

    public func serialize(_ output: borrowing Output, into buffer: inout Form.Node) throws(Form.Error) { try write(copy output, &buffer) }
}
