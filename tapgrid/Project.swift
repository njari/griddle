import SwiftUI
import Foundation

// The Project model represents a saved grid configuration.
// It is Codable and Identifiable, making it compatible with local storage
// as well as easy conversion to JSON for remote server storage.
struct Project: Codable, Identifiable {
    var id: UUID = UUID()
    let rows: Int
    let cols: Int
    let paintedCells: [Int]          // List of indices of painted cells.
    let selectedColor: ColorData     // The chosen painting color represented in a codable form.
    let zoomScale: CGFloat           // Current zoom scale of the grid.
    let dateCreated: Date = Date()   // Timestamp when the project was created.
    
    // Nested struct to represent Color in a codable way.
    struct ColorData: Codable {
        let red: Double
        let green: Double
        let blue: Double
        let opacity: Double
        
        // Converts a SwiftUI Color to ColorData using UIColor.
        init(color: Color) {
            let uiColor = UIColor(color)
            var r: CGFloat = 0, g: CGFloat = 0, b: CGFloat = 0, a: CGFloat = 0
            uiColor.getRed(&r, green: &g, blue: &b, alpha: &a)
            self.red = Double(r)
            self.green = Double(g)
            self.blue = Double(b)
            self.opacity = Double(a)
        }
        
        // Converts ColorData back to a SwiftUI Color.
        func toColor() -> Color {
            return Color(red: red, green: green, blue: blue, opacity: opacity)
        }
    }
    
    // Convenience initializer to create a Project from grid configuration.
    init(rows: Int, cols: Int, paintedCells: [Int], selectedColor: Color, zoomScale: CGFloat) {
        self.rows = rows
        self.cols = cols
        self.paintedCells = paintedCells
        self.selectedColor = ColorData(color: selectedColor)
        self.zoomScale = zoomScale
    }
    
    // Example function to encode the project as JSON data.
    func encodeToJSON() -> Data? {
        let encoder = JSONEncoder()
        encoder.dateEncodingStrategy = .iso8601
        return try? encoder.encode(self)
    }
}
