//
//  LedgerView-ViewModel.swift
//  SplitShit
//
//  Created by Hadley Gaines on 11/29/26.
//
import SQLiteData
import SwiftUI

extension LedgerView {
    @Observable
    class ViewModel {
        @ObservationIgnored @Dependency(\.defaultDatabase)
        var database
        @ObservationIgnored @FetchOne
        var ledger: Ledger
        @ObservationIgnored @FetchAll
        var transactions: [Transaction]
        @ObservationIgnored @FetchAll
        var people: [Person]
        var newTransaction: Transaction.Draft?

        init(ledger: Ledger) {
            _ledger = FetchOne(wrappedValue: ledger)
            _transactions = FetchAll(Transaction.where { transaction in
                transaction.ledgerId.eq(ledger.id)
            })
            _people = FetchAll(Person.where { person in
                person.ledgerId.eq(ledger.id)
            })
        }

        func saveTransaction(transaction: Transaction.Draft) {
            try! database.write { db in
                try Transaction.insert { transaction }.execute(db)
            }
            newTransaction = nil
        }

        func cancel() {
            newTransaction = nil
        }

        func calculateShares() -> [Person.ID: Int] {
            let total = transactions.reduce(0) { totalSoFar, transaction in
                totalSoFar + transaction.amount
            }

            let expectedSharePerPerson = total / people.count

            var shares = people.reduce(into: [:]) { shares, person in
                shares[person.id] = expectedSharePerPerson
            }

            for transaction in transactions {
                let person = transaction.paidBy
                shares[person]! -= transaction.amount
            }

            return shares
        }
    }
}
