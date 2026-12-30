//
//  ArrowStepsBar.swift
//  DesignSystem
//
//  Created by Rodrigo Okido on 27/05/26.
//

import SwiftUI

struct ArrowStepsBar: View {
    
    // MARK: - Private Properties
    
    /// Arrow depth.
    private let arrowDepth: CGFloat = 16
    
    // MARK: - Public Properties
    
    /// List of each step within the arrows steps bar.
    let items: [StepItem]
    
    /// Indicates the current step the bar is focused on or stopped.
    let currentStep: Int

    // MARK: - Content
    var body: some View {
        HStack(spacing: -arrowDepth) {
            ForEach(Array(items.enumerated()), id: \.offset) { index, item in
                let isFuture = index > currentStep

                ZStack {
                    ArrowStepShape(isFirst: index == 0)
                        .fill(isFuture ? item.color.opacity(0.3) : item.color)
                    Text(item.label)
                        .font(.headline)
                        .fontWeight(.semibold)
                        .foregroundStyle(isFuture ? AppColor.textWhite.color.opacity(0.5) : AppColor.textWhite.color)
                        .shadow(color: .black.opacity(0.18), radius: 1, x: 0, y: 1)
                        .padding(.leading, arrowDepth + 6)
                        .padding(.trailing, arrowDepth + 4)
                        .lineLimit(1)
                        .minimumScaleFactor(0.5)
                }
                .frame(maxWidth: .infinity, minHeight: 44)
                .zIndex(Double(items.count - index))
            }
        }
    }
}
