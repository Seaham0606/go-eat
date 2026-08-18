//
//  GoEatDataService.swift
//  Go Eat
//
//  Foundation for future Supabase-backed database operations. Restaurant
//  data still comes from RestaurantData.swift — this service is not wired
//  into AppStore or the UI yet.
//

import Foundation
import Supabase

final class GoEatDataService {
    static let shared = GoEatDataService()

    private let client: SupabaseClient

    init(client: SupabaseClient = SupabaseManager.client) {
        self.client = client
    }

    /// Minimal, non-destructive connectivity check: asks PostgREST for a row
    /// count on a reference table via a HEAD request, so no row data is
    /// transferred and no data is read or written.
    @discardableResult
    func testConnection() async throws -> Int {
        let response = try await client
            .from("cities")
            .select("*", head: true, count: .exact)
            .execute()
        return response.count ?? 0
    }
}
