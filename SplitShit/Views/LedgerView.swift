//
//  LedgerView.swift
//  SplitShit
//
//  Created by Hadley Gaines on 11/23/26.
//

import SwiftUI
import SQLiteData

struct LedgerView: View {
    @Dependency(\.defaultDatabase) var database
    @FetchOne(Ledger.find(1))
    var ledger: Ledger!
    @FetchAll var transactions: [Transaction]
    @FetchAll var people: [Person]
    @State var newTransaction: Transaction.Draft?
    
    init() {
        _transactions = FetchAll(Transaction.where { transaction in
            transaction.ledgerId.eq(ledger.id)
        })
        _people = FetchAll(Person.where { person in
            person.ledgerId.eq(ledger.id)
        })
    }
    
    var body: some View {
        VStack(spacing: .zero) {
            List {
                Section("People") {
                    ForEach(people) { person in
                        Text(person.name)
                    }
                }
                Section("Tranasctions") {
                    ForEach(transactions) { transaction in
                        Text("$\(transaction.amount / 100) - \(transaction.label), paid by \(people.first(where: {$0.id == transaction.paidBy })!.name)")
                    }
                }
            }
        }
        .navigationTitle(ledger.name)
        .toolbar {
            ToolbarItem {
                Button("New") {
                    newTransaction = Transaction.Draft(ledgerId: ledger.id, paidBy: 1)
                }
            }
        }
        .sheet(item: $newTransaction) { transaction in
            NavigationStack {
                EditTransactionView(transaction: transaction, saveAction: saveTransaction, cancelAction: cancel)
            }
        }
    }
    
    private func saveTransaction(transaction: Transaction.Draft) -> Void {
        try! database.write { db in
            try Transaction.insert { transaction } .execute(db)
        }
        newTransaction = nil
    }
    
    private func cancel() -> Void {
        newTransaction = nil
    }
}

#Preview(traits: .dependencies { $0.defaultDatabase = try appDatabase()}) {
    NavigationStack {
        LedgerView()
    }
}
