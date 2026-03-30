import SwiftUI

struct OccurrenceImageCarouselView: View {
    let imageURLs: [String]

    @State private var selectedIndex = 0

    var body: some View {
        if imageURLs.isEmpty {
            ContentUnavailableView(
                "No images",
                systemImage: "photo"
            )
        } else {
            VStack(spacing: 12) {
                ZStack {
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color(.secondarySystemBackground))

                    AsyncImage(url: URL(string: imageURLs[selectedIndex])) { phase in
                        switch phase {
                        case .empty:
                            ProgressView()
                                .frame(maxWidth: .infinity, minHeight: 220)
                        case .success(let image):
                            image
                                .resizable()
                                .scaledToFit()
                                .frame(maxWidth: .infinity, minHeight: 220, maxHeight: 280)
                                .clipShape(RoundedRectangle(cornerRadius: 12))
                        case .failure:
                            ContentUnavailableView(
                                "Image unavailable",
                                systemImage: "exclamationmark.triangle"
                            )
                            .frame(maxWidth: .infinity, minHeight: 220)
                        @unknown default:
                            EmptyView()
                                .frame(maxWidth: .infinity, minHeight: 220)
                        }
                    }
                }

                HStack {
                    Button {
                        if selectedIndex > 0 {
                            selectedIndex -= 1
                        }
                    } label: {
                        Image(systemName: "chevron.left")
                            .frame(width: 36, height: 36)
                    }
                    .buttonStyle(.bordered)
                    .disabled(selectedIndex == 0)

                    Spacer()

                    Text("\(selectedIndex + 1) of \(imageURLs.count)")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)

                    Spacer()

                    Button {
                        if selectedIndex < imageURLs.count - 1 {
                            selectedIndex += 1
                        }
                    } label: {
                        Image(systemName: "chevron.right")
                            .frame(width: 36, height: 36)
                    }
                    .buttonStyle(.bordered)
                    .disabled(selectedIndex == imageURLs.count - 1)
                }
            }
            .padding(.vertical, 4)
        }
    }
}
