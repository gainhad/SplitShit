//
//  LedgerView-ViewModel.swift
//  SplitShit
//
//  Created by Hadley Gaines on 11/29/26.
//
import SwiftUI
import SQLiteData

extension LedgerView {
    @Observable
    class ViewModel {
        @ObservationIgnored @FetchOne var ledger: Ledger
        @ObservationIgnored @FetchAll var transactions: [Transaction]
        @ObservationIgnored @FetchAll var people: [Person]
        
        
        
        init(ledger: Ledger) {
            _ledger = FetchOne(wrappedValue: ledger)
            _transactions = FetchAll(Transaction.where { transaction in
                transaction.ledgerId.eq(ledger.id)
            })
            _people = FetchAll(Person.where { person in
                person.ledgerId.eq(ledger.id)
            })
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
}
