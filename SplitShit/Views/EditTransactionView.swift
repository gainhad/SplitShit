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
    let people: [Person]
    let saveAction: (Transaction.Draft) -> Void
    let cancelAction: () -> Void

    var body: some View {
        Form {
            TextField("Label", text: $transaction.label)
            TextField("Amount", value: $transaction.amount, format: .number)
            Picker("Paid By", selection: $transaction.paidBy) {
                ForEach(people) { person in
                    Text(person.name)
                }
            }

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
        EditTransactionView(transaction: previewTransaction, people: [Person(id: 0, ledgerId: previewTransaction.id!, name: "Hadley")], saveAction: { _ in }, cancelAction: {})
    }
}
