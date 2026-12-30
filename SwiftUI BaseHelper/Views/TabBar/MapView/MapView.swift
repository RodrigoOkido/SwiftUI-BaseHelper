//
//  MapView.swift
//  SwiftUI BaseHelper
//
//  Created by Rodrigo Okido on 17/10/22.
//

import SwiftUI
import MapKit
import CoreLocation
import DesignSystem

struct MapView: View {
    
    // MARK: - ViewModel
    @State private var viewModel: MapViewModel

    // MARK: - Initializer
    init(viewModel: MapViewModel = MapViewModel()) {
        self.viewModel = viewModel
    }

    // MARK: - Content
    var body: some View {

        ZStack {
            Map(position: $viewModel.position, interactionModes: .all) {
                if viewModel.isTrackingUser {
                    UserAnnotation()
                }
            }
            .ignoresSafeArea(edges: [.top, .leading, .trailing])
            .onChange(of: viewModel.isTrackingUser) {
                viewModel.updateUserTracking()
            }

            VStack {
                Spacer()
                HStack {
                    Spacer()
                    Toggle("Your Location?", isOn: $viewModel.isTrackingUser)
                        .padding()
                        .foregroundStyle(AppColor.textWhite.color)
                }
                .padding(InsetSpacing.quark)
                .background(AppColor.backgroundBlack.color)
                .opacity(OpacityLevel.opaque)
            }
        }
        .alert("Localization Denied", isPresented: $viewModel.isLocationDenied) {
            Button("Go to settings") {
                UIApplication.shared.open(URL(string: UIApplication.openSettingsURLString)!)
            }
            Button("Cancel", role: .cancel) {}
        } message: {
            Text("Please enable localizations permission in App Settings to track your current location.")
        }
    }
}

#Preview {
    MapView()
}
