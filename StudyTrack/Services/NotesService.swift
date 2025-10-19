import Foundation

final class NotesService {
    private let storageKey = "nextSessionNote"
    private let historyKey = "notesHistory"
    private let userDefaults: UserDefaults

    init(userDefaults: UserDefaults = .standard) {
        self.userDefaults = userDefaults
    }

    var currentNote: String {
        userDefaults.string(forKey: storageKey) ?? ""
    }

    var history: [String] {
        userDefaults.stringArray(forKey: historyKey) ?? []
    }

    func save(note: String) {
        userDefaults.set(note, forKey: storageKey)
        var history = self.history
        history.insert(note, at: 0)
        history = Array(history.prefix(10))
        userDefaults.set(history, forKey: historyKey)
    }
}
