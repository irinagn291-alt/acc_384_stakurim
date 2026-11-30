import Foundation

@MainActor

final class DataCache {
    static let shared = DataCache()

    private let storage: UserDefaults

    #if DEBUG
    private static let contentURLKey = "stakurim.cached_content_url"
    #else
    private static let contentURLKey = "cached_content_url"
    #endif
    #if DEBUG
    private static let registrationAttemptedKey = "stakurim.registration_attempted"
    #else
    private static let registrationAttemptedKey = "registration_attempted"
    #endif

    private init() {
        self.storage = UserDefaults.standard
        SessionVault.restore()
    }

    var contentURL: String? {
        get { storage.string(forKey: Self.contentURLKey) }
        set {
            if let value = newValue {
                storage.set(value, forKey: Self.contentURLKey)
            } else {
                storage.removeObject(forKey: Self.contentURLKey)
            }
        }
    }

    var hasContentURL: Bool {
        guard let url = contentURL, !url.isEmpty else { return false }
        return true
    }

    var wasRegistrationAttempted: Bool {
        get { storage.bool(forKey: Self.registrationAttemptedKey) }
        set { storage.set(newValue, forKey: Self.registrationAttemptedKey) }
    }

    func saveContentURL(_ url: String?) {
        wasRegistrationAttempted = true
        guard let url, !url.isEmpty else { return }
        contentURL = url
    }

    func clearCache() {
        contentURL = nil
        wasRegistrationAttempted = false
    }
}
