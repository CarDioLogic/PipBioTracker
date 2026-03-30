import SwiftUI

struct SpeciesOccurencesFavoritesList: View {
    @ObservedObject var favoritesStore: FavoritesStore
    let service: SpeciesOccurencesService

    var body: some View {
        NavigationStack {
            Group {
                if favoritesStore.favorites.isEmpty {
                    Text("No favorites saved yet.")
                        .foregroundStyle(.secondary)
                } else {
                    List {
                        ForEach(Array(favoritesStore.favorites), id: \.id) { favorite in
                            NavigationLink {
                                SpeciesOccurenceDetailView(
                                    key: favorite.id,
                                    service: service
                                )
                            } label: {
                                HStack(spacing: 12) {
                                    if let firstImageURLString = favorite.stillImageURL,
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
                                        if let genericName = favorite.genericName,
                                           !genericName.isEmpty {
                                            Text(genericName)
                                                .font(.headline)
                                        }

                                        Text("Observed: \(timeAgo(year: favorite.year, month: favorite.month, day: favorite.day))")
                                            .font(.subheadline)
                                    }

                                    Spacer()
                                }
                            }
                        }
                        .onDelete(perform: removeFavorite)
                    }
                }
            }
            .navigationTitle("Favorites")
        }
    }

    private func removeFavorite(at offsets: IndexSet) {
        favoritesStore.favorites.remove(atOffsets: offsets)
    }
}
