//
//  LedgerView.swift
//  SplitShit
//
//  Created by Hadley Gaines on 11/23/26.
//

import SQLiteData
import SwiftUI

struct LedgerView: View {
    let ledger: Ledger
    @State var viewModel: ViewModel

    init(ledger: Ledger) {
        self.ledger = ledger
        _viewModel = State(initialValue: ViewModel(ledger: ledger))
    }

    var body: some View {
        VStack(spacing: .zero) {
            List {
                Section("People") {
                    ForEach(viewModel.people) { person in
                        Text("\(person.name) ($\(viewModel.calculateShares()[person.id]! / 100))")
                    }
                }
                Section("Tranasctions") {
                    ForEach(viewModel.transactions) { transaction in
                        Text("$\(transaction.amount / 100) - \(transaction.label), paid by \(viewModel.people.first(where: { $0.id == transaction.paidBy })!.name)")
                    }
                }
            }
        }
        .navigationTitle(viewModel.ledger.name)
        .toolbar {
            ToolbarItem {
                Button("New") {
                    viewModel.newTransaction = Transaction.Draft(ledgerId: ledger.id, paidBy: 1)
                }
            }
        }
        .sheet(item: $viewModel.newTransaction) { transaction in
            NavigationStack {
                EditTransactionView(transaction: transaction, people: viewModel.people, saveAction: viewModel.saveTransaction, cancelAction: viewModel.cancel)
            }
        }
    }
}

#Preview(traits: .dependencies { $0.defaultDatabase = try appDatabase() }) {
    @Dependency(\.defaultDatabase) var database
    let ledger = try! database.read { db in
        try Ledger.find(1).fetchOne(db)
    }
    NavigationStack {
        LedgerView(ledger: ledger!)
    }
}
