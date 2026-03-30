import SwiftUI

struct SpeciesOccurrencesListView: View {
    @ObservedObject var viewModel: SpeciesOccurencesListViewModel
    @ObservedObject var favoritesStore: FavoritesStore
    let service: SpeciesOccurencesService

    var body: some View {
        Group {
            if viewModel.isLoading && viewModel.items.isEmpty {
                ProgressView()
            } else if let error = viewModel.errorMessage, viewModel.items.isEmpty {
                Text(error)
            } else if viewModel.items.isEmpty {
                Text("No occurences detected nearby!")
            } else {
                List {
                    ForEach(viewModel.items, id: \.id) { occurence in
                        HStack(alignment: .top, spacing: 12) {

                            NavigationLink {
                                SpeciesOccurenceDetailView(
                                    key: occurence.key,
                                    service: service
                                )
                            } label: {

                                HStack(spacing: 12) {

                                    if let firstImageURLString = occurence.stillImageURLs.first,
                                       let url = URL(string: firstImageURLString) {
                                        AsyncImage(url: url) { image in
                                            image
                                                .resizable()
                                                .scaledToFill()
                                        } placeholder: {
                                            ProgressView()
                                        }
                                        .frame(width: 72, height: 72)
                                        .clipShape(RoundedRectangle(cornerRadius: 8))
                                    }

                                    VStack(alignment: .leading, spacing: 4) {
                                        if let genericName = occurence.genericName, !genericName.isEmpty {
                                            Text(genericName)
                                                .font(.headline)
                                        } else {
                                            Text("Unknown generic name")
                                                .font(.headline)
                                        }

                                        Text("Observed: \(timeAgo(year: occurence.year, month: occurence.month, day: occurence.day))")
                                            .font(.subheadline)
                                            .foregroundStyle(.secondary)
                                    }

                                    Spacer()
                                    
                                    Button {
                                        if favoritesStore.isFavorite(occurence) {
                                            favoritesStore.remove(occurence)
                                        } else {
                                            favoritesStore.add(occurence)
                                        }
                                    } label: {
                                        Image(systemName: favoritesStore.isFavorite(occurence) ? "heart.fill" : "heart")
                                            .font(.title3)
                                    }
                                    .buttonStyle(.plain)
                                }
                            }
                        }
                        .padding(.vertical, 4)
                        .onAppear {
                            Task {
                                await viewModel.loadMoreIfNeeded(currentItem: occurence)
                            }
                        }
                    }

                    if viewModel.isLoadingMore {
                        HStack {
                            Spacer()
                            ProgressView()
                            Spacer()
                        }
                    }
                }
            }
        }
        .task {
            if viewModel.items.isEmpty {
                await viewModel.loadSpeciesOccurences()
            }
        }
    }
}
