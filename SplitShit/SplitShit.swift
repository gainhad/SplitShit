import SQLiteData
import SwiftUI

@main struct SplitShit: App {
    var ledger: Ledger!

    init() {
        prepareDependencies {
            $0.defaultDatabase = try! appDatabase()
            ledger = try! $0.defaultDatabase.read { db in
                try Ledger.find(1).fetchOne(db)
            }
        }
    }

    var body: some Scene {
        WindowGroup {
            NavigationStack {
                LedgerView(ledger: ledger)
            }
        }
    }
}
