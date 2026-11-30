//
//  Person.swift
//  SplitShit
//
//  Created by Hadley Gaines on 11/29/26.
//
import SQLiteData

@Table("people")
struct Person: Identifiable {
    let id: Int
    let ledgerId: Ledger.ID
    var name: String = ""
}

extension Person.Draft: Identifiable {}
