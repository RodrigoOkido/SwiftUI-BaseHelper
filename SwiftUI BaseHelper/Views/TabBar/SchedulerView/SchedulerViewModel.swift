//
//  SchedulerViewModel.swift
//  SwiftUI BaseHelper
//
//  Created by Rodrigo Okido on 13/05/25.
//
import SwiftUI
import SwiftData

@Observable
class SchedulerViewModel: BaseViewModel {
    
    // MARK: - Private Properties
    private let dataSource: SwiftDataEventService
    
    // MARK: - Public Properties
    var events: [Event] = []
        
    // MARK: - Initializer
    init(dataSource: SwiftDataEventService) {
        self.dataSource = dataSource
    }
}

// MARK: - Public Methods
extension SchedulerViewModel {
    
    func loadEvents() {
        viewState = .loading
        do {
            events = try dataSource.fetchEvents()
            viewState = .loaded
        } catch {
            viewState = .error(error)
        }
    }
    
    func addSampleEvent() {
        let event = Event(id: UUID(), name: "Sample Event", date: .now, eventDescription: "My description")
        do {
            try dataSource.addEvent(event)
            loadEvents()
        } catch {
            viewState = .error(error)
        }
    }
}
