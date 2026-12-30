//
//  SchedulerView.swift
//  SwiftUI BaseHelper
//
//  Created by Rodrigo Okido on 13/05/25.
//
import SwiftUI
import DesignSystem
import SwiftData

struct SchedulerView: View {
        
    // MARK: - ViewModel
    @State private var viewModel: SchedulerViewModel
    
    // MARK: - Initializer
    init(viewModel: SchedulerViewModel = SchedulerViewModel(dataSource: .shared)) {
        self.viewModel = viewModel
    }
    
    // MARK: - Content
    var body: some View {
        VStack {
            switch viewModel.viewState {
            case .loading:
                LoadingView()
            case .loaded:
                contentView
            case .error(let error):
                ErrorView(errorMessage: viewModel.getRequestErrorMessage(from: error),
                          actionLabel: "Try again",
                          action: viewModel.loadEvents)
            }
        }
        .navigationTitle("Scheduler View")
        .onAppear {
            viewModel.loadEvents()
        }
    }
}

// MARK: - Content
private extension SchedulerView {
    
    var contentView: some View {
        VStack {
            Text("This is a Swift Data Sample")
            List(viewModel.events) { event in
                eventRow(event)
                    .listRowSeparator(.hidden)
            }
            .listStyle(.plain)
            Button("Add new event sample") {
                viewModel.addSampleEvent()
            }
            .frame(maxWidth: .infinity)
            .padding()
            .background(AppColor.backgroundBlue.color)
            .foregroundStyle(AppColor.textWhite.color)
            .clipShape(.rect(cornerRadius: CornerRadius.xxs))
        }
    }
    
    func eventRow(_ event: Event) -> some View {
        VStack {
            HStack {
                Text(event.name)
                Text(event.date.getFormatted(format: .localDateType2))
            }
            Text(event.eventDescription)
        }
        .frame(maxWidth: .infinity)
        .padding()
        .overlay {
            RoundedRectangle(cornerRadius: CornerRadius.md)
                .stroke(.blue, lineWidth: BorderWidth.thick)
        }
    }
}
