import CryptoKit
import Foundation
import OpenFeature

/// Inputs to a cache-key generator. The provider hashes whatever the generator returns.
public struct CacheKeyInput {
    public let url: String
    /// The `Authorization` header value, if any.
    public let auth: String?
    public let targetingKey: String?
    public let context: EvaluationContext?
}

extension OfrepProviderOptions {
    func cacheKeyHash(for context: EvaluationContext?) -> String {
        let input = CacheKeyInput(
            url: endpoint,
            auth: headers?.first { $0.key.lowercased() == "authorization" }?.value,
            targetingKey: context?.getTargetingKey(),
            context: context)
        let material = cacheKeyGenerator(input)
        return SHA256.hash(data: Data(material.utf8)).map { String(format: "%02x", $0) }.joined()
    }

    /// A JSON array keeps field boundaries unambiguous and a missing value distinct from an empty one.
    /// A custom generator can call this and append its own fields.
    public static func defaultCacheKey(_ input: CacheKeyInput) -> String {
        let json = try? JSONEncoder().encode([input.url, input.auth, input.targetingKey])
        return String(decoding: json ?? Data(), as: UTF8.self)
    }
}
