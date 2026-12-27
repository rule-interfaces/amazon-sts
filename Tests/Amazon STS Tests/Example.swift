import Byte
import File_System
import IETF_RFC_3986
import IETF_RFC_8259
import XML

struct Example: Sendable, CustomStringConvertible {
    let operation: String
    let title: String
    let input: [String]
    let output: [String]
    let reply: String

    var description: String { "\(operation): \(title)" }
}

extension Example {
    typealias Value = IETF.RFC.`8259`.Value

    static let version = "2011-06-15"
    static let namespace = "https://sts.amazonaws.com/doc/2011-06-15/"

    static func all() throws -> [Self] {
        let folder = #filePath.split(separator: "/", omittingEmptySubsequences: false).dropLast(2).joined(separator: "/")
        let model = try IETF.RFC.`8259`.Decode.parse(try File(File.Path("\(folder)/Fixtures/smithy.json")).read.bytes())
        var examples: [Self] = []
        for (name, shape) in Self.members(model["shapes"]) where shape["type"]?.string == "operation" {
            let operation = String(name.split(separator: "#").last ?? "")
            for example in shape["traits"]?["smithy.api#examples"]?.array ?? [] {
                let output = example["output"]
                let result = Self.markup("\(operation)Result", output)
                examples.append(
                    Self(
                        operation: operation,
                        title: example["title"]?.string ?? "",
                        input: Self.flat(example["input"], at: ""),
                        output: Self.flat(output, at: ""),
                        reply: "<\(operation)Response xmlns=\"\(Self.namespace)\">\(result)<ResponseMetadata><RequestId>c6104cbe</RequestId></ResponseMetadata></\(operation)Response>"
                    )
                )
            }
        }
        return examples
    }

    var form: String {
        let marks = ["Action=\(operation)", "Version=\(Self.version)"]
        return (marks + input.map(Self.escaped)).joined(separator: "&")
    }

    var sent: [String] { (["Action=\(operation)", "Version=\(Self.version)"] + input).sorted() }
}

extension Example {
    static func members(_ value: Value?) -> [(String, Value)] {
        guard let object = value?.object else { return [] }
        return object.map { (String($0.key), $0.value) }
    }

    static func flat(_ value: Value?, at path: String) -> [String] {
        guard let value else { return [] }
        let prefix = path.isEmpty ? "" : "\(path)."
        if value.object != nil { return members(value).flatMap { flat($0.1, at: prefix + $0.0) } }
        if let array = value.array { return array.enumerated().flatMap { flat($0.element, at: "\(prefix)member.\($0.offset + 1)") } }
        return ["\(path)=\(text(value))"]
    }

    static func flat(_ xml: XML, at path: String) -> [String] {
        let prefix = path.isEmpty ? "" : "\(path)."
        var children: [String] = []
        var count = 0
        for child in xml.children() {
            let name = child.element.name
            if name == "member" { count += 1 }
            children += flat(child, at: prefix + (name == "member" ? "member.\(count)" : name))
        }
        return children.isEmpty ? ["\(path)=\(String(xml))"] : children
    }

    static func flat(form text: String) -> [String] {
        text.split(separator: "&").map { pair in
            String(decoding: IETF.RFC.`3986`.percentDecode(String(pair).replacing("+", with: " ").utf8), as: UTF8.self)
        }
    }

    static func markup(_ name: String, _ value: Value?) -> String {
        guard let value else { return "<\(name)/>" }
        let content =
            if value.object != nil {
                members(value).map { markup($0.0, $0.1) }.joined()
            } else if let array = value.array {
                array.map { markup("member", $0) }.joined()
            } else {
                text(value).replacing("&", with: "&amp;").replacing("<", with: "&lt;")
            }
        return "<\(name)>\(content)</\(name)>"
    }

    static func text(_ value: Value) -> String {
        value.string ?? value.number.map { "\($0)" } ?? value.bool.map { "\($0)" } ?? ""
    }

    static func escaped(_ pair: String) -> String {
        guard let equals = pair.firstIndex(of: "=") else { return pair }
        let value = IETF.RFC.`3986`.percentEncode(pair[pair.index(after: equals)...].utf8, allowing: .unreserved)
        return "\(pair[..<equals])=\(String(decoding: value, as: UTF8.self))"
    }
}
