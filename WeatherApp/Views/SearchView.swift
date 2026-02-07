//
//  SearchView.swift
//  WeatherApp
//
//  Created by Аружан Картам on 08.02.2026.
//

import SwiftUI

struct SearchView: View {
    @ObservedObject var viewModel: WeatherViewModel
    @FocusState private var isSearchFocused: Bool
    
    var body: some View {
        VStack(spacing: 0) {
            // Search Bar
            HStack(spacing: 12) {
                Image(systemName: "magnifyingglass")
                    .foregroundColor(.gray)
                
                TextField("Search city...", text: $viewModel.searchQuery)
                    .font(.body)
                    .focused($isSearchFocused)
                    .autocorrectionDisabled()
                    .textInputAutocapitalization(.words)
                
                if !viewModel.searchQuery.isEmpty {
                    Button(action: {
                        viewModel.clearSearch()
                    }) {
                        Image(systemName: "xmark.circle.fill")
                            .foregroundColor(.gray)
                    }
                    .buttonStyle(.plain)
                }
                
                if viewModel.isSearching {
                    ProgressView()
                        .scaleEffect(0.8)
                }
            }
            .padding(12)
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color(.systemBackground))
                    .shadow(color: .black.opacity(0.1), radius: 8, x: 0, y: 2)
            )
            .padding(.horizontal, 16)
            .padding(.top, 8)
            
            // Search Results
            if !viewModel.searchResults.isEmpty {
                ScrollView {
                    LazyVStack(spacing: 0) {
                        ForEach(viewModel.searchResults) { city in
                            CityRow(city: city) {
                                viewModel.selectCity(city)
                                isSearchFocused = false
                            }
                            
                            if city.id != viewModel.searchResults.last?.id {
                                Divider()
                                    .padding(.leading, 56)
                            }
                        }
                    }
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            .fill(Color(.systemBackground))
                            .shadow(color: .black.opacity(0.1), radius: 8, x: 0, y: 4)
                    )
                    .padding(.horizontal, 16)
                    .padding(.top, 8)
                }
                .frame(maxHeight: 300)
            }
            
            // Empty State
            if viewModel.searchQuery.isEmpty && viewModel.selectedCity == nil {
                Spacer()
                
                VStack(spacing: 16) {
                    Image(systemName: "cloud.sun.fill")
                        .font(.system(size: 80))
                        .foregroundStyle(.blue, .yellow)
                        .symbolEffect(.bounce)
                    
                    Text("Weather App")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                    
                    Text("Search for a city to see the weather")
                        .font(.body)
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 32)
                }
                
                Spacer()
            }
        }
        .background(Color(.systemGroupedBackground))
    }
}

// MARK: - City Row
struct CityRow: View {
    let city: City
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 12) {
                // Icon
                ZStack {
                    Circle()
                        .fill(Color.blue.opacity(0.1))
                        .frame(width: 40, height: 40)
                    
                    Image(systemName: "mappin.fill")
                        .font(.system(size: 16))
                        .foregroundColor(.blue)
                }
                
                // Info
                VStack(alignment: .leading, spacing: 2) {
                    Text(city.name)
                        .font(.body)
                        .fontWeight(.medium)
                        .foregroundColor(.primary)
                    
                    Text(city.fullName)
                        .font(.caption)
                        .foregroundColor(.secondary)
                        .lineLimit(1)
                }
                
                Spacer()
                
                Image(systemName: "chevron.right")
                    .font(.caption)
                    .foregroundColor(.gray)
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 10)
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    SearchView(viewModel: WeatherViewModel())
}
