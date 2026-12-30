//
//  APIViewModel.swift
//  SwiftUI BaseHelper
//
//  Created by Rodrigo Okido on 12/10/22.
//

import Foundation
import SwiftUI

@Observable
class APIViewModel: BaseViewModel {
    
    // MARK: - Private Properties
    private var movieDBService: MovieDBRepositoryProtocol
    
    // MARK: - Public Properties
    var popularMovies: [Movie]
    
    // MARK: - Initializer
    init(popularMovies: [Movie] = [],
         movieDBService: MovieDBRepositoryProtocol = MovieDBRepository()) {
        self.popularMovies = popularMovies
        self.movieDBService = movieDBService
    }
}

// MARK: - Public Methods
extension APIViewModel {
    
    /// Retrieve popular movies when necessary.
    func requestPopularMoviesIfNeeded() async {
        if case .loaded = viewState { return }
        await requestPopularMovies()
    }
    
    /// Retrieve popular movies from TMDB API.
    func requestPopularMovies() async {
        viewState = .loading
        let response = await movieDBService.getMovies()
        
        switch response {
        case .success(let data):
            popularMovies = data
            viewState = .loaded
        case .failure(let error):
            viewState = .error(error)
        }
    }
}
