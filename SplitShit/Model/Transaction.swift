//
//  Transaction.swift
//  SplitShit
//
//  Created by Hadley Gaines on 11/23/26.
//
import SQLiteData

@Table
struct Transaction: Identifiable {
    let id: Int
    let ledgerId: Ledger.ID
    var paidBy: Person.ID
    var amount: Int = 0
    var label: String = ""
}

extension Transaction.Draft: Identifiable {}
