//
//  CardService.swift
//  Financial
//
//  Created by Mikhail Zhachko on 25/12/2026.
//

import CoreData

final class CardService {
    
    func createCard(from data: CardCreationData, in context: NSManagedObjectContext) -> Card {
        let card = Card(context: context)
        card.id = UUID().uuidString
        card.dateCreated = Date()
        card.number = data.number
        card.cvv = data.cvv
        card.expirationDate = data.expirationDate
        card.color = data.color
        card.logo = data.logo
        return card
    }
    private func findCard(with id: String, in context: NSManagedObjectContext) throws -> Card? {
        let request: NSFetchRequest<Card> = Card.fetchRequest()
        request.predicate = NSPredicate(format: "id == %@", id)
        request.fetchLimit = 1
        return try context.fetch(request).first
    }
    func fetchCard(with id: String, in context: NSManagedObjectContext) async throws -> Card? {
        try await context.perform {
            try self.findCard(with: id, in: context)
        }
    }
    func fetchCards(in context: NSManagedObjectContext) async throws -> [Card] {
        try await context.perform {
            let request: NSFetchRequest<Card> = Card.fetchRequest()
            request.sortDescriptors = [
                NSSortDescriptor(key: "dateCreated", ascending: false)
            ]
            return try context.fetch(request)
        }
    }
    func deleteCard(with id: String, in context: NSManagedObjectContext) async throws {
        try await context.perform {
            guard let card = try self.findCard(with: id, in: context) else { return }
            context.delete(card)
        }
    }
    func deleteCards(in context: NSManagedObjectContext) async throws {
        try await context.perform {
            let request: NSFetchRequest<Card> = Card.fetchRequest()
            let cards = try context.fetch(request)
            for card in cards {
                context.delete(card)
            }
        }
    }
}
