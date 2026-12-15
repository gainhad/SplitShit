//
//  HomeView.swift
//  SplitShit
//
//  Created by Hadley Gaines on 11/23/26.
//

import SwiftUI
import SQLiteData

struct HomeView: View {
    @Dependency(\.defaultDatabase) var database
    @FetchAll var ledgers: [Ledger]
    @State var newLedger: Ledger.Draft?
    
    var body: some View {
        
        List(ledgers) { ledger in
            NavigationLink(ledger.name) {
                LedgerView(ledger: ledgers.first!)
            }
        }
        .navigationTitle("Ledgers")
        .toolbar() {
            Button("New") {
                newLedger = Ledger.Draft()
            }
        }
        .sheet(item: $newLedger) { ledger in
            NavigationStack {
                EditLedgerView(ledger: ledger, saveAction: create, cancelAction: cancel)
            }
        }
    }
    
    private func create(ledger: Ledger.Draft) -> Void {
        try! database.write { db in
            try Ledger.insert { ledger }.execute(db)
        }
        newLedger = nil
    }
    
    private func cancel() -> Void {
        newLedger = nil
    }
}

#Preview(traits: .dependencies { $0.defaultDatabase = try appDatabase()}) {
    HomeView()
}
