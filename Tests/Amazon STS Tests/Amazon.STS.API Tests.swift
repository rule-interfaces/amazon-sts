import Amazon_STS
import Amazon_STS_Test_Support
import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import Synchronization
import Testing
import XML

@Suite struct `Amazon.STS.API Tests` {}

extension `Amazon.STS.API Tests` {
    @Test(arguments: try Example.all())
    func `each request and reply of the model is read and written as Amazon states it`(example: Example) async throws {
        // SAFETY: a Mutex, not an actor: it guards one short write and one read of this text, none across an await; no atomic holds a string.
        let sent = Mutex("")
        let sts = Amazon.STS.API(sending: { (request: HTTP.Router.Request) async throws(Never) -> HTTP.Router.Response in
            sent.withLock { $0 = text(request.content) }
            return HTTP.Router.Response(status: .ok, headers: [], content: bytes(example.reply))
        })
        var asked = try Amazon.STS.API.router.request(for: .getCallerIdentity(.init()))
        asked.content = bytes(example.form)

        let answer = await HTTP.answer(asked, with: sts)

        #expect(Example.flat(form: sent.withLock { $0 }).sorted() == example.sent)
        #expect(answer.status == .ok)
        let root = try XML.parse(text(answer.content)).root
        #expect(root.element.name == "\(example.operation)Response")
        #expect(Example.flat(root["\(example.operation)Result"], at: "").sorted() == example.output.sorted())
    }

    @Test
    func `the model gives examples of twelve operations`() throws {
        let examples = try Example.all()

        #expect(examples.count == 14)
        #expect(Set(examples.map(\.operation)).count == 12)
    }
}

extension `Amazon.STS.API Tests` {
    @Test
    func `a call is a POST to the root of a form that names it, with lists counted from one`() throws {
        let call = Amazon.STS.API.Call.assumeRole(
            .init(roleArn: "arn:aws:iam::123456789012:role/demo", roleSessionName: "session", tags: [.init(key: "Project", value: "a b")], transitiveTagKeys: ["Project"])
        )
        let request = try Amazon.STS.API.router.request(for: call)

        #expect(request.method == .post)
        #expect(request.target.reference == "/")
        #expect(request.headers[.contentType].first?.text == "application/x-www-form-urlencoded")
        #expect(
            Set(Example.flat(form: text(request.content))) == [
                "Action=AssumeRole", "Version=2011-06-15", "RoleArn=arn:aws:iam::123456789012:role/demo", "RoleSessionName=session",
                "Tags.member.1.Key=Project", "Tags.member.1.Value=a b", "TransitiveTagKeys.member.1=Project",
            ]
        )
        #expect(try Amazon.STS.API.Laws.reads(call))
    }

    @Test
    func `each address of a region is the one the model's rules give`() {
        #expect(Amazon.STS.origin(region: "eu-west-1") == "https://sts.eu-west-1.amazonaws.com")
        #expect(Amazon.STS.dualStackOrigin(region: "eu-west-1") == "https://sts.eu-west-1.api.aws")
        #expect(Amazon.STS.fipsOrigin(region: "us-east-1") == "https://sts-fips.us-east-1.amazonaws.com")
    }
}
