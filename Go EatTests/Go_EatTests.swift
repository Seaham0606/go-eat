//
//  Go_EatTests.swift
//  Go EatTests
//
//  Created by Sihan Liu on 2026-08-13.
//

import Testing
@testable import Go_Eat

struct Go_EatTests {

    @Test func example() async throws {
        // Write your test here and use APIs like `#expect(...)` to check expected conditions.
    }

    @Test func supabaseConnectivity() async throws {
        let count = try await GoEatDataService.shared.testConnection()
        #expect(count >= 0)
    }

}
