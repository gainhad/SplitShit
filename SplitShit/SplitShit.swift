import SwiftUI
import SQLiteData

@main struct SplitShit: App {
    init() {
        prepareDependencies {
            $0.defaultDatabase = try! appDatabase()
        }
    }
    var body: some Scene {
        WindowGroup {
            NavigationStack {
                LedgerView()
            }
        }
    }
}
