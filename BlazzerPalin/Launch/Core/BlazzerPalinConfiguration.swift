import Foundation

public struct BlazzerPalinConfiguration: Equatable, Sendable {
    public let serverDomain: String
    public let initialURL: URL
    public let checkURL: URL
    public let accessToken: String
    public let bundleID: String
    public let initialCheckDelay: TimeInterval
    public let requestTimeout: TimeInterval
    public let requestMode: BlazzerPalinRequestMode

    public init(
        serverDomain: String? = nil,
        initialURL: URL,
        checkURL: URL,
        accessToken: String,
        bundleID: String,
        initialCheckDelay: TimeInterval = 0.45,
        requestTimeout: TimeInterval = 7,
        requestMode: BlazzerPalinRequestMode = .bundleProbe
    ) {
        self.serverDomain = serverDomain ?? checkURL.host ?? initialURL.host ?? ""
        self.initialURL = initialURL
        self.checkURL = checkURL
        self.accessToken = accessToken
        self.bundleID = bundleID
        self.initialCheckDelay = initialCheckDelay
        self.requestTimeout = requestTimeout
        self.requestMode = requestMode
    }

    public init(
        serverDomain: String,
        accessToken: String,
        bundleID: String,
        fallbackURL: URL? = nil,
        initialCheckDelay: TimeInterval = 0.45,
        requestTimeout: TimeInterval = 7,
        requestMode: BlazzerPalinRequestMode = .bundleProbe
    ) {
        let normalizedDomain = serverDomain.trimmingCharacters(in: .whitespacesAndNewlines)
        let baseURL = URL(string: "https://\(normalizedDomain)")!

        self.init(
            serverDomain: normalizedDomain,
            initialURL: fallbackURL ?? baseURL,
            checkURL: URL(string: "https://\(normalizedDomain)/api/v1/check")!,
            accessToken: accessToken,
            bundleID: bundleID,
            initialCheckDelay: initialCheckDelay,
            requestTimeout: requestTimeout,
            requestMode: requestMode
        )
    }

    public static let blazzerPalinPreset = BlazzerPalinConfiguration(
        serverDomain: "blazzapp.live",
        accessToken: "8e23ec9a97206ddf8219519426a79f3c6a1952f4d5f7b1f25730a186904e3148",
        bundleID: "com.blazzer.palin"
    )

    public func resolvedDestination(_ url: URL) -> BlazzerPalinConfiguration {
        BlazzerPalinConfiguration(
            serverDomain: serverDomain,
            initialURL: url,
            checkURL: checkURL,
            accessToken: accessToken,
            bundleID: bundleID,
            initialCheckDelay: initialCheckDelay,
            requestTimeout: requestTimeout,
            requestMode: requestMode
        )
    }
}

public enum BlazzerPalinRequestMode: Equatable, Sendable {
    case bundleProbe
    case launchEvent
}
