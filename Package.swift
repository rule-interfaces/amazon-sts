// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "amazon-sts",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Amazon STS", targets: ["Amazon STS"]),
        .library(name: "Amazon STS HTTP Client", targets: ["Amazon STS HTTP Client"]),
        .library(name: "Amazon STS Test Support", targets: ["Amazon STS Test Support"]),
    ],
    traits: [
        .trait(name: "HTTPClient", description: "Amazon STS HTTP Client: the region's address over an http-client that signs"),
        .trait(name: "Generator", description: "Amazon STS Generator: writes the Generated folders from the pinned Smithy model"),
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/amazon-publications", branch: "main"),
        .package(
            url: "https://github.com/rule-codes/amazon-signature",
            branch: "main",
            traits: [.trait(name: "HTTPClient", condition: .when(traits: ["HTTPClient"]))]
        ),
        .package(
            url: "https://github.com/rule-codes/amazon-smithy",
            branch: "main",
            traits: [.trait(name: "Command", condition: .when(traits: ["Generator"]))]
        ),
        .package(
            url: "https://github.com/rule-codes/openapi",
            branch: "main",
            traits: [.trait(name: "Command", condition: .when(traits: ["Generator"]))]
        ),
        .package(url: "https://github.com/rule-codes/interface", branch: "main"),
        .package(url: "https://github.com/rule-codes/http", branch: "main"),
        .package(url: "https://github.com/rule-codes/http-router", branch: "main", traits: ["Either", "Form", "Interface", "XML"]),
        .package(
            url: "https://github.com/rule-codes/http-client",
            branch: "main",
            traits: [.trait(name: "Interface", condition: .when(traits: ["HTTPClient"]))]
        ),
        .package(url: "https://github.com/rule-codes/form", branch: "main", traits: ["IETF_RFC_3339", "XML"]),
        .package(url: "https://github.com/rule-codes/xml", branch: "main"),
        .package(url: "https://github.com/rule-codes/coder", branch: "main"),
        .package(url: "https://github.com/rule-codes/byte", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-3339", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-3986", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-9110", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-8259", branch: "main"),
        .package(url: "https://github.com/rule-codes/file-system", branch: "main"),
    ],
    targets: [
        .target(
            name: "Amazon STS Types",
            dependencies: [
                .product(name: "Form XML", package: "form"),
                .product(name: "Amazon", package: "amazon-publications"),
                .product(name: "Byte", package: "byte"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Form", package: "form"),
                .product(name: "Form IETF RFC 3339", package: "form"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router XML", package: "http-router"),
                .product(name: "IETF RFC 3339", package: "ietf-rfc-3339"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "XML", package: "xml"),
            ]
        ),
        .target(
            name: "Amazon STS",
            dependencies: [
                .target(name: "Amazon STS Types"),
                .product(name: "Byte", package: "byte"),
                .product(name: "Form", package: "form"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Form", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router Reply", package: "http-router"),
                .product(name: "HTTP Router XML", package: "http-router"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Interface", package: "interface"),
                .product(name: "XML", package: "xml"),
            ]
        ),
        .target(
            name: "Amazon STS HTTP Client",
            dependencies: [
                .target(name: "Amazon STS"),
                .product(name: "Amazon Signature", package: "amazon-signature", condition: .when(traits: ["HTTPClient"])),
                .product(name: "Amazon Signature HTTP Client", package: "amazon-signature", condition: .when(traits: ["HTTPClient"])),
                .product(name: "HTTP Client", package: "http-client", condition: .when(traits: ["HTTPClient"])),
                .product(name: "HTTP Client Interface", package: "http-client", condition: .when(traits: ["HTTPClient"])),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986", condition: .when(traits: ["HTTPClient"])),
            ]
        ),
        .target(
            name: "Amazon STS Test Support",
            dependencies: [
                .target(name: "Amazon STS")
            ]
        ),
        .executableTarget(
            name: "Amazon STS Generator",
            dependencies: [
                .product(name: "Amazon Smithy Command", package: "amazon-smithy", condition: .when(traits: ["Generator"])),
                .product(name: "OpenAPI Interface Command", package: "openapi", condition: .when(traits: ["Generator"])),
            ]
        ),
        .testTarget(
            name: "Amazon STS Tests",
            dependencies: [
                .target(name: "Amazon STS"),
                .target(name: "Amazon STS HTTP Client"),
                .target(name: "Amazon STS Test Support"),
                .product(name: "Amazon Signature", package: "amazon-signature", condition: .when(traits: ["HTTPClient"])),
                .product(name: "Byte", package: "byte"),
                .product(name: "File System", package: "file-system"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Client", package: "http-client", condition: .when(traits: ["HTTPClient"])),
                .product(name: "HTTP Client Interface", package: "http-client", condition: .when(traits: ["HTTPClient"])),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986"),
                .product(name: "IETF RFC 8259", package: "ietf-rfc-8259"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "XML", package: "xml"),
            ]
        ),
        .testTarget(
            name: "Amazon STS Test Support Tests",
            dependencies: [
                .target(name: "Amazon STS"),
                .target(name: "Amazon STS Test Support"),
            ]
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .strictMemorySafety(),
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableExperimentalFeature("Lifetimes"),
            .treatAllWarnings(as: .error),
        ]
}
