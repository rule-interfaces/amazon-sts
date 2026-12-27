import Byte
public import Coder
public import HTTP
public import HTTP_Router
import HTTP_Router_XML
public import IETF_RFC_9110
import XML

extension Amazon.STS.Failure {
    @frozen public struct Refusal: Hashable, Sendable {
        public init() {}
    }
}

extension Amazon.STS.Failure.Refusal: Coding {
    public typealias Input = HTTP.Router.Response
    public typealias Output = Amazon.STS.Failure
    public typealias Buffer = HTTP.Router.Response
    public typealias Failure = HTTP.Router.Error
    public typealias Body = Never

    public func parse(_ input: inout HTTP.Router.Response) throws(HTTP.Router.Error) -> Amazon.STS.Failure {
        guard input.status.isClientError || input.status.isServerError else { throw .mismatch }
        var reason: Amazon.STS.Failure.Reason?
        if var content = input.content, !content.isEmpty {
            do throws(XML.Error) {
                reason = try Self.document.parse(&content)
            } catch {
                reason = nil
            }
        }
        input.content = nil
        return .refused(input.status, reason: reason)
    }

    public func serialize(_ output: Amazon.STS.Failure, into buffer: inout HTTP.Router.Response) throws(HTTP.Router.Error) {
        guard case .refused(let status, let reason) = output else { throw .unprintable }
        buffer.status = status
        buffer.content = nil
        buffer.headers.remove(.contentType)
        guard let reason else { return }
        do throws(XML.Error) {
            var content: [Byte] = []
            try Self.document.serialize(reason, into: &content)
            buffer.content = content
        } catch {
            throw .unprintable
        }
        buffer.headers.append(HTTP.Field(name: .contentType, value: .init(unchecked: "text/xml")))
    }

    static var document: HTTP.Body.XML<Amazon.STS.Failure.Reason> { .init(Amazon.STS.Failure.Reason.markup, as: "ErrorResponse") }
}
