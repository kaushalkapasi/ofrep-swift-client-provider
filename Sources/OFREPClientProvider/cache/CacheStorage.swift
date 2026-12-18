import Foundation

/// Opaque bytes, so implementations need no knowledge of OFREP. Calls can come from any thread.
public protocol CacheStorage: AnyObject {
    func load() -> Data?
    func save(_ data: Data)
    func remove()
}

public final class InMemoryCacheStorage: CacheStorage {
    private let lock = NSLock()
    private var data: Data?

    public init() {}

    public func load() -> Data? {
        lock.lock()
        defer { lock.unlock() }
        return data
    }

    public func save(_ data: Data) {
        lock.lock()
        defer { lock.unlock() }
        self.data = data
    }

    public func remove() {
        lock.lock()
        defer { lock.unlock() }
        data = nil
    }
}
