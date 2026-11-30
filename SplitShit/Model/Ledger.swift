//
//  Ledger.swift
//  SplitShit
//
//  Created by Hadley Gaines on 11/23/26.
//
import SQLiteData

@Table
struct Ledger: Identifiable {
    let id: Int
    var name: String = ""
}

extension Ledger.Draft: Identifiable {}
