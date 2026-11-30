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
        @ObservationIgnored
        @FetchOne var ledger: Ledger
        
        init(ledger: Ledger) {
            _ledger = FetchOne(wrappedValue: ledger)
        }
    }
}
