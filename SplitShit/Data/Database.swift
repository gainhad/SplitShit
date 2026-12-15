//
//  Database.swift
//  SplitShit
//
//  Created by Hadley Gaines on 11/28/26.
//

import OSLog
import SQLiteData

func appDatabase() throws -> any DatabaseWriter {
    @Dependency(\.context) var context

    var configuration = Configuration()

    #if DEBUG
        configuration.prepareDatabase { db in
            db.trace(options: .profile) {
                if context == .preview {
                    print("\($0.expandedDescription)")
                } else {
                    logger.debug("\($0.expandedDescription)")
                }
            }
        }
    #endif

    #if DEBUG
        let database = try DatabaseQueue()
    #else
        let database = try defaultDatabase(configuration: configuration)
    #endif
    logger.info("open '\(database.path)'")

    var migrator = DatabaseMigrator()

    #if DEBUG
        migrator.eraseDatabaseOnSchemaChange = true
    #endif

    migrator.registerMigration("Create tables") { db in
        try #sql("""
        CREATE TABLE "ledgers"(
            "id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
            "name" TEXT NOT NULL
        )
        """)
        .execute(db)

        try #sql("""
        CREATE TABLE "transactions"(
            "id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
            "label" TEXT NOT NULL,
            "amount" INTEGER NOT NULL,
            "ledgerId" INTEGER NOT NULL,
            "paidBy" INTEGER NOT NULL,
            FOREIGN KEY(ledgerId) REFERENCES ledgers(id)
        )
        """)
        .execute(db)

        try #sql("""
        CREATE TABLE "people"(
            "id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
            "name" TEXT NOT NULL,
            "ledgerId" INTEGER NOT NULL,
            FOREIGN KEY(ledgerId) REFERENCES ledgers(id)
        )
        """)
        .execute(db)
    }
    try migrator.migrate(database)

    #if DEBUG
        try database.write { db in
            try db.seed {
                Ledger(id: 1, name: "Test Ledger")
                Person(id: 1, ledgerId: 1, name: "Hadley")
                Person(id: 2, ledgerId: 1, name: "Claire")
                Transaction(id: 1, ledgerId: 1, paidBy: 1, amount: 100, label: "First")
                Transaction(id: 2, ledgerId: 1, paidBy: 2, amount: 1200, label: "Second")
                Transaction(id: 3, ledgerId: 1, paidBy: 1, amount: 1100, label: "Third")
                Transaction(id: 4, ledgerId: 1, paidBy: 1, amount: 1000, label: "Four")
                Transaction(id: 5, ledgerId: 1, paidBy: 2, amount: 1200, label: "Five")
                Transaction(id: 6, ledgerId: 1, paidBy: 1, amount: 400, label: "Six")
                Transaction(id: 7, ledgerId: 1, paidBy: 1, amount: 100, label: "Seventh")
                Transaction(id: 8, ledgerId: 1, paidBy: 2, amount: 1200, label: "Eighth")
                Transaction(id: 9, ledgerId: 1, paidBy: 1, amount: 1100, label: "Ninth")
                Transaction(id: 10, ledgerId: 1, paidBy: 1, amount: 1000, label: "Tenth")
                Transaction(id: 11, ledgerId: 1, paidBy: 2, amount: 1200, label: "Eleventh")
                Transaction(id: 12, ledgerId: 1, paidBy: 1, amount: 400, label: "Twelfth")
            }
        }
    #endif

    return database
}

private nonisolated let logger = Logger(subsystem: "SplitShit", category: "Database")
