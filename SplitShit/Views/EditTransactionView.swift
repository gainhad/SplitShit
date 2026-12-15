//
//  EditTransactionView.swift
//  SplitShit
//
//  Created by Hadley Gaines on 11/27/26.
//

import SQLiteData
import SwiftUI

struct EditTransactionView: View {
    @Dependency(\.defaultDatabase) var database
    @State var transaction: Transaction.Draft
    let saveAction: (Transaction.Draft) -> Void
    let cancelAction: () -> Void

    var body: some View {
        Form {
            TextField("Label", text: $transaction.label)
            TextField("Amount", value: $transaction.amount, format: .number)

        }.toolbar {
            Button("Cancel", role: .destructive, action: cancelAction)
            Button("Save", role: .confirm) {
                saveAction(transaction)
            }
        }
    }
}

private var previewTransaction: Transaction.Draft {
    Transaction.Draft(ledgerId: 1, paidBy: 1)
}

#Preview(traits: .dependencies { $0.defaultDatabase = try appDatabase() }) {
    NavigationStack {
        EditTransactionView(transaction: previewTransaction, saveAction: { _ in }, cancelAction: {})
    }
}
