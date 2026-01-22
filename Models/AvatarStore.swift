import SwiftUI
import UIKit
import Combine

final class AvatarStore: ObservableObject {
    @Published var image: UIImage?

    init() {
        self.image = AvatarStore.load()
    }

    func update(with image: UIImage) {
        AvatarStore.save(image)
        self.image = image
    }

    static let filename = "profile.jpg"

    static func save(_ image: UIImage) {
        guard let data = image.jpegData(compressionQuality: 0.9) else { return }
        let url = documentsURL().appendingPathComponent(filename)
        try? data.write(to: url, options: .atomic)
    }

    static func load() -> UIImage? {
        let url = documentsURL().appendingPathComponent(filename)
        guard let data = try? Data(contentsOf: url) else { return nil }
        return UIImage(data: data)
    }

    static func documentsURL() -> URL {
        FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
    }
}
