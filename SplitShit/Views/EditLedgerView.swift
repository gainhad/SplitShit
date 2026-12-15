//
//  EditLedgerView.swift
//  SplitShit
//
//  Created by Hadley Gaines on 11/27/26.
//

import SwiftUI

struct EditLedgerView: View {
    @State var ledger: Ledger.Draft
    let saveAction: (Ledger.Draft) -> Void
    let cancelAction: () -> Void

    var body: some View {
        Form {
            TextField("Name", text: $ledger.name)
        }
        .toolbar {
            ToolbarItem(placement: .cancellationAction) {
                Button("Cancel", role: .cancel, action: cancelAction)
            }
            ToolbarItem(placement: .confirmationAction) {
                Button("Save", role: .confirm) {
                    saveAction(ledger)
                }
            }
        }
    }
}

// #Preview {
//    NavigationStack {
//        EditLedgerView(ledger: Ledger.Draft(), saveAction: {_ in }, cancelAction: {})
//    }
// }
