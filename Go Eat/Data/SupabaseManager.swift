//
//  SupabaseManager.swift
//  Go Eat
//
//  Centralized Supabase client configuration.
//

import Foundation
import Supabase

enum SupabaseManager {
    // Publishable (anon) key — safe to ship in the app binary. Access control
    // is enforced server-side by Row Level Security, not by keeping this secret.
    private static let projectURL = URL(string: "https://arxmmluaghuomhbufher.supabase.co")!
    private static let publishableKey = "sb_publishable_eb_UK6ecMrwKU-TuVIHX7g_oLoJPpVr"

    static let client = SupabaseClient(
        supabaseURL: projectURL,
        supabaseKey: publishableKey
    )
}
