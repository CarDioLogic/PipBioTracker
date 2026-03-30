import SwiftUI
import CoreLocation
import Combine

struct SpeciesOccurrencesFilterView: View {
    @ObservedObject var model: SpeciesOccurencesFilter
    @ObservedObject var viewModel: SpeciesOccurencesListViewModel
    @ObservedObject var locationManager: LocationManager

    @State private var isMinimized = true
    @State private var hasAutoApplied = false

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                Text("Location")
                    .font(.headline)

                Spacer()

                Button {
                    withAnimation {
                        isMinimized.toggle()
                    }
                } label: {
                    Image(systemName: isMinimized ? "chevron.down" : "chevron.up")
                }
            }

            if !isMinimized {
                VStack(alignment: .leading, spacing: 16) {
                    VStack(alignment: .leading, spacing: 8) {
                        HStack {
                            TextField("Latitude", text: $model.latitude)
                                .padding(10)
                                .background(
                                    RoundedRectangle(cornerRadius: 8)
                                        .stroke(
                                            model.latitudeError == nil
                                            ? Color.gray.opacity(0.4)
                                            : Color.red,
                                            lineWidth: 1
                                        )
                                )
                                .keyboardType(.numbersAndPunctuation)

                            TextField("Longitude", text: $model.longitude)
                                .padding(10)
                                .background(
                                    RoundedRectangle(cornerRadius: 8)
                                        .stroke(
                                            model.longitudeError == nil
                                            ? Color.gray.opacity(0.4)
                                            : Color.red,
                                            lineWidth: 1
                                        )
                                )
                                .keyboardType(.numbersAndPunctuation)
                        }

                        if let latitudeError = model.latitudeError {
                            Text(latitudeError)
                                .font(.caption)
                                .foregroundStyle(.red)
                        }

                        if let longitudeError = model.longitudeError {
                            Text(longitudeError)
                                .font(.caption)
                                .foregroundStyle(.red)
                        }
                    }

                    VStack(alignment: .leading, spacing: 8) {
                        Text("Groups")
                            .font(.subheadline)
                            .fontWeight(.semibold)

                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 8) {
                                ForEach(SpeciesClassFilter.allCases) { speciesClass in
                                    let isSelected = model.selectedClasses.contains(speciesClass)

                                    Button {
                                        model.toggleClass(speciesClass)
                                    } label: {
                                        HStack(spacing: 6) {
                                            Image(systemName: speciesClass.iconName)
                                            Text(speciesClass.title)
                                        }
                                        .font(.subheadline)
                                        .padding(.horizontal, 12)
                                        .padding(.vertical, 8)
                                        .background(
                                            Capsule()
                                                .fill(isSelected ? Color.blue.opacity(0.18) : Color.gray.opacity(0.12))
                                        )
                                        .overlay(
                                            Capsule()
                                                .stroke(isSelected ? Color.blue : Color.gray.opacity(0.3), lineWidth: 1)
                                        )
                                    }
                                    .buttonStyle(.plain)
                                }
                            }
                        }
                    }

                    VStack(alignment: .leading) {
                        HStack {
                            Text("Radius")
                            Spacer()
                            Text("\(Int(model.radius)) km")
                                .foregroundStyle(.secondary)
                        }

                        Slider(value: $model.radius, in: 1...100, step: 1)
                    }

                    HStack {
                        Button("Reset") {
                            model.resetToCurrentLocation()
                        }
                        .buttonStyle(.borderedProminent)
                        .disabled(!model.canReset)

                        Button("Apply") {
                            Task {
                                await applyFilter()
                            }
                        }
                        .buttonStyle(.borderedProminent)
                        .disabled(!model.isValid)
                    }
                }
                .transition(.opacity.combined(with: .move(edge: .top)))
            }
        }
        .padding()
        .onReceive(locationManager.$currentLocation.compactMap { $0 }) { location in
            model.setCurrentLocation(location)

            guard !hasAutoApplied else { return }
            guard model.isValid else { return }

            hasAutoApplied = true

            Task {
                await applyFilter()
            }
        }
    }

    private func applyFilter() async {
        guard model.isValid else { return }

        await viewModel.loadSpeciesOccurences(
            latitude: model.latitude.trimmingCharacters(in: .whitespacesAndNewlines),
            longitude: model.longitude.trimmingCharacters(in: .whitespacesAndNewlines),
            radius: String(model.radius),
            classKeys: Array(model.selectedClasses).map(\.classKey)
        )
    }
}
