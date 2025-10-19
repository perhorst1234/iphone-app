import Foundation

final class MagisterService {
    enum Error: Swift.Error {
        case notAuthenticated
        case network
        case decoding
    }

    private let session = URLSession(configuration: .default)
    private var token: String?

    func linkAccount(username: String, password: String) async throws {
        // Placeholder for real Magister authentication.
        try await Task.sleep(nanoseconds: 250_000_000)
        token = "mock-token"
    }

    func unlink() {
        token = nil
    }

    var isLinked: Bool {
        token != nil
    }

    func fetchHomework() async throws -> [MagisterHomework] {
        guard isLinked else { throw Error.notAuthenticated }
        try await Task.sleep(nanoseconds: 200_000_000)
        // Placeholder mocked data
        return [
            MagisterHomework(title: "Essay planning", course: "History", dueDate: Date().addingTimeInterval(86_400)),
            MagisterHomework(title: "Problem set", course: "Mathematics", dueDate: Date().addingTimeInterval(172_800))
        ]
    }
}
