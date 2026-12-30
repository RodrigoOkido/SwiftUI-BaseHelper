//
//  ProgressBarView.swift
//  DesignSystem
//
//  Created by Rodrigo Okido on 20/05/26.
//

import SwiftUI

/// Thickness values of the progress bar. If not defined, .medium will be used
public enum ProgressThickness: CGFloat {
    case small = 2
    case medium = 3
    case big = 4
    case huge = 6
    case giant = 10
}

/// Styles of the progress bar. If not defined, .linear will be used.
public enum ProgressStyle {
    case linear
    case circular
}

/// Communicates the status of an ongoing process to the user.
///
/// Use `ProgressBarView` whenever an operation has a measurable duration and
/// the user would otherwise be left wondering whether anything is happening —
/// file uploads, downloads, media exports, or any background task where
/// progress can be expressed as a value between `0.0` and `1.0`.
///
/// Two visual styles are available:
/// - `.linear` — a full-width horizontal bar, best for task screens and lists.
/// - `.circular` — a ring with a percentage label at its center, suited for
///   compact contexts such as cards or dashboards.
///
/// Thickness is controlled independently via `ProgressThickness` so the bar
/// can be made more prominent without changing its color or progress value.
///
/// Usage example:
/// ```swift
/// // Upload feedback on a file row
/// ProgressBarView(progress: uploadProgress, statusColor: .blue)
///
/// // Circular storage indicator
/// ProgressBarView(progress: 0.73, style: .circular, thickness: .giant)
///     .frame(width: 80, height: 80)
/// ```
public struct ProgressBarView: View {
    
    // MARK: - Property Wrappers
    
    /// Progress value of the progress bar
    @State private var progress: CGFloat
    
    // MARK: - Private Properties

    /// Style of the progress bar. If not defined, linear will be used.
    private var style: ProgressStyle
    
    /// Color of the progress bar.
    private var statusColor: Color
    
    /// Thickness of the progress bar.
    private var thickness: ProgressThickness
    
    // MARK: - Initializer
    public init(progress: CGFloat,
                style: ProgressStyle = .linear,
                statusColor: Color = .green,
                thickness: ProgressThickness = .medium
    ) {
        self.progress = min(max(progress, 0), 1)
        self.style = style
        self.statusColor = statusColor
        self.thickness = thickness
    }
    
    // MARK: - Content
    public var body: some View {
        
        switch style {
        case .linear:
            ProgressView(value: progress)
                .progressViewStyle(.linear)
                .tint(statusColor)
                .scaleEffect(x: 1, y: thickness.rawValue)
                .accessibilityLabel(Text("Linear Progress Bar", bundle: .module))
                .accessibilityValue(String(format: "%.0f%% completed", progress * 100))
        case .circular:
            ZStack {
                Circle()
                    .stroke(Color.gray.opacity(0.3), lineWidth: thickness.rawValue)
                Circle()
                    .trim(from: 0, to: progress)
                    .stroke(statusColor, style: StrokeStyle(lineWidth: thickness.rawValue - 1, lineCap: .round))
                    .rotationEffect(.degrees(-90))
                    .animation(.easeInOut, value: progress)
                Text(progress, format: .percent.precision(.fractionLength(0)))
                    .font(.headline)
                    .bold()
            }
            .accessibilityLabel(Text("Circular Progress Bar", bundle: .module))
            .accessibilityValue(String(format: "%.0f%% completed", progress * 100))
        }
    }
}

#Preview {
    VStack(spacing: 24) {
        ProgressBarView(progress: 0.7)
        ProgressBarView(progress: 0.4, statusColor: .orange, thickness: .huge)
        ProgressBarView(progress: 0.7, style: .circular, thickness: .giant)
            .frame(width: 100, height: 100)
    }
    .padding()
}
