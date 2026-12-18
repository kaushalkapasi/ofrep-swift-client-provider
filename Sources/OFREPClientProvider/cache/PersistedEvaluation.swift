import Foundation

/// `data` keeps the OFREP wire format.
struct PersistedEvaluation: Codable {
    static let currentVersion = 1
    // ponytail: one entry, so only the most recent cache key is kept; key entries by hash for multi-user caching.

    var version = currentVersion
    let cacheKeyHash: String
    let etag: String?
    let writtenAt: Date
    let data: EvaluationResponseDTO
}
