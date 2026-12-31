//
//  APIMovieDetailView.swift
//  SwiftUI BaseHelper
//
//  Created by Rodrigo Yukio Okido on 14/10/22.
//

import SwiftUI
import DesignSystem

struct APIMovieDetailView: View {
    
    // MARK: - ViewModel
    @State var viewModel: APIMovieDetailViewModel

    // MARK: - Initializer
    init(viewModel: APIMovieDetailViewModel) {
        self.viewModel = viewModel
    }

    // MARK: - Content
    var body: some View {
        ScrollView {
            VStack {
                AsyncImage(url: URL(string: viewModel.movie.poster_path ?? "")) { image in
                    image.resizable()
                } placeholder: {
                    Text(viewModel.movie.title)
                }
                .frame(width: WidthSize.lg,
                       height: HeightSize.xxl,
                       alignment: .center)
                .clipShape(.rect(cornerRadius: CornerRadius.sm))
                VStack(alignment: .leading) {
                    Text(viewModel.movie.title)
                        .font(.title2)
                        .bold()
                    Text(viewModel.movie.overview)
                        .padding()
                    HStack {
                        Text("Vote average:")
                            .bold()
                        Text(String(format: "%.2f", viewModel.movie.vote_average))
                    }
                    Spacer()
                }
            }
            .padding()
        }
    }
}
