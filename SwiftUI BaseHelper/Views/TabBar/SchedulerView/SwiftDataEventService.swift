//
//  SwiftDataEventService.swift
//  SwiftUI BaseHelper
//
//  Created by Rodrigo Okido on 13/05/25.
//
import Foundation
import SwiftData

class SwiftDataEventService {
    
    // MARK: - Private Properties
    private let modelContainer: ModelContainer
    private let modelContext: ModelContext
    
    // MARK: - Public Properties
    @MainActor
    static let shared = SwiftDataEventService()
    
    // MARK: - Initializer
    @MainActor
    private init() {
        self.modelContainer = try! ModelContainer(for: Event.self,
                                                  configurations: ModelConfiguration(isStoredInMemoryOnly: true))
        self.modelContext = modelContainer.mainContext
    }
    
    // MARK: - Public Methods
    func fetchEvents() throws -> [Event]  {
        do {
            return try modelContext.fetch(FetchDescriptor<Event>(sortBy: [SortDescriptor(\.date)]))
        } catch {
            throw RequestError(errorType: .undefined,
                               errorMessage: "Not able to fetch events")
        }
    }
    
    func addEvent(_ event: Event) throws {
        modelContext.insert(event)
        do {
            try modelContext.save()
        } catch {
            // Otherwise the unsaved event would still be returned by the next fetch.
            modelContext.rollback()
            throw RequestError(errorType: .undefined,
                               errorMessage: "Not able to add event")
        }
    }
}
