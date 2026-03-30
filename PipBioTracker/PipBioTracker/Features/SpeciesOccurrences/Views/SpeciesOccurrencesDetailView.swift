import SwiftUI

struct SpeciesOccurenceDetailView: View {
    let key: Int
    @StateObject private var viewModel: SpeciesOccurenceDetailViewModel

    init(key: Int, service: SpeciesOccurencesService) {
        self.key = key
        _viewModel = StateObject(
            wrappedValue: SpeciesOccurenceDetailViewModel(service: service)
        )
    }

    var body: some View {
        Group {
            if viewModel.isLoading {
                ProgressView()
            } else if let error = viewModel.errorMessage {
                ContentUnavailableView(
                    "Error",
                    systemImage: "exclamationmark.triangle",
                    description: Text(error)
                )
            } else if let item = viewModel.item {
                List {
                    Section("Images") {
                        OccurrenceImageCarouselView(
                            imageURLs: item.stillImageURLs
                        )
                    }
                    Section("Taxonomic details") {
                        detailRow("Scientific name", item.scientificName)
                        detailRow("Generic name", item.genericName ?? "")
                        detailRow("Kingdom", item.kingdom)
                        detailRow("Phylum", item.phylum)
                        detailRow("Order", item.order)
                        detailRow("Family", item.family)
                        detailRow("Genus", item.genus)
                    }

                    Section("Observation") {
                        detailRow(
                            "Observed",
                            formattedObservationDate(
                                year: item.year,
                                month: item.month,
                                day: item.day
                            )
                        )
                    }

                    Section("Location") {
                        detailRow("Latitude", item.decimalLatitude.map { String(format: "%.6f", $0) })
                        detailRow("Longitude", item.decimalLongitude.map { String(format: "%.6f", $0) })
                    }
                }
            } else {
                ContentUnavailableView(
                    "No details",
                    systemImage: "leaf"
                )
            }
        }
        .navigationTitle("Occurrence details")
        .navigationBarTitleDisplayMode(.inline)
        .task {
            await viewModel.load(key: key)
        }
    }

    @ViewBuilder
    private func detailRow(_ title: String, _ value: String?) -> some View {
        HStack(alignment: .top) {
            Text(title)
            Spacer()
            Text(displayValue(value))
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.trailing)
        }
    }

    private func displayValue(_ value: String?) -> String {
        guard let value, !value.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            return "—"
        }
        return value
    }
}
