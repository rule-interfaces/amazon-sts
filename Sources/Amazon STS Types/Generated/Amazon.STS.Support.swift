public import Form

extension Amazon.STS {
    public static func origin(region: String = "us-east-1") -> String {
        var address = ""
        address.reserveCapacity(26 + region.utf8.count)
        address += "https://sts."
        address += region
        address += ".amazonaws.com"
        return address
    }

    public static func dualStackOrigin(region: String = "us-east-1") -> String {
        var address = ""
        address.reserveCapacity(20 + region.utf8.count)
        address += "https://sts."
        address += region
        address += ".api.aws"
        return address
    }

    public static func fipsOrigin(region: String = "us-east-1") -> String {
        var address = ""
        address.reserveCapacity(31 + region.utf8.count)
        address += "https://sts-fips."
        address += region
        address += ".amazonaws.com"
        return address
    }

    public static func fipsDualStackOrigin(region: String = "us-east-1") -> String {
        var address = ""
        address.reserveCapacity(25 + region.utf8.count)
        address += "https://sts-fips."
        address += region
        address += ".api.aws"
        return address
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
