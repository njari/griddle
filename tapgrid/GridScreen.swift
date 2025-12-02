import SwiftUI

struct GridSize {
    let rows: Int
    let cols: Int
}

struct GridScreen: View {
    @State private var m: String = ""
    @State private var n: String = ""
    @State private var gridSize: GridSize? = nil
    @State private var selectedColor: Color = Color.pink.opacity(0.6)
    @State private var zoomScale: CGFloat = 1.0
    // Move painted cells state to the parent view so that it can be saved.
    @State private var paintedCells: [Int: Color] = [:]

    var body: some View {
        VStack {
            header
            ScrollView {
                if let gs = gridSize {
                    gridView(for: gs)
                } else {
                    inputForm
                }
            }
            .padding()
        }
    }
    
    private var header: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Image(systemName: "square.grid.3x3.fill")
                    .resizable()
                    .frame(width: 32, height: 32)
                Text("Crochet Grid")
                    .font(.title2)
                    .fontWeight(.bold)
            }
            Text("Create your stitch pattern grid")
                .font(.subheadline)
        }
        .padding()
        .background(
            LinearGradient(gradient: Gradient(colors: [ColorConstants.headerGradientStart, ColorConstants.headerGradientEnd]),
                           startPoint: .leading, endPoint: .trailing)
        )
        .foregroundColor(ColorConstants.headerTextColor)
    }
    
    private var inputForm: some View {
        VStack(spacing: 16) {
            VStack(alignment: .leading) {
                Text("Number of Rows (m)")
                    .font(.headline)
                TextField("Enter rows", text: $m)
                    .keyboardType(.numberPad)
                    .padding()
                    .background(
                        RoundedRectangle(cornerRadius: 10)
                            .strokeBorder(Color.gray, lineWidth: 1)
                    )
            }
            VStack(alignment: .leading) {
                Text("Number of Columns (n)")
                    .font(.headline)
                TextField("Enter columns", text: $n)
                    .keyboardType(.numberPad)
                    .padding()
                    .background(
                        RoundedRectangle(cornerRadius: 10)
                            .strokeBorder(Color.gray, lineWidth: 1)
                    )
            }
            Button(action: createGrid) {
                Text("Create Grid")
                    .foregroundColor(.white)
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(ColorConstants.createGridButtonColor)
                    .cornerRadius(10)
            }
            .disabled(!isValidInput())
            // Tip section
            VStack(alignment: .leading, spacing: 4) {
                Text("Tip:")
                    .font(.subheadline)
                    .bold()
                Text("Click squares to color them, then drag to paint across the grid!")
                    .font(.caption)
            }
            .padding()
            .background(ColorConstants.tipBackgroundColor)
            .cornerRadius(10)
        }
        .padding(.horizontal)
    }
    
    private func gridView(for size: GridSize) -> some View {
        VStack(spacing: 16) {
            HStack {
                Text("\(size.rows) × \(size.cols) grid")
                    .foregroundColor(.gray)
                Spacer()
                Button(action: resetGrid) {
                    Text("New Grid")
                        .padding(.horizontal)
                        .padding(.vertical, 8)
                        .background(ColorConstants.newGridButtonBackground)
                        .cornerRadius(8)
                }
            }
            // Display the grid with zoom, and a Save Project button.
            VStack(spacing: 16) {
                StitchGrid(rows: size.rows, cols: size.cols, selectedColor: $selectedColor, painted: $paintedCells)
                    .scaleEffect(zoomScale)
                    .gesture(
                        MagnificationGesture()
                            .onChanged { value in
                                zoomScale = value
                            }
                            .onEnded { value in
                                zoomScale = value
                            }
                    )
                // Button to zoom out so that the entire grid is visible.
                Button(action: {
                    withAnimation {
                        zoomScale = 0.5
                    }
                }) {
                    Text("Zoom Out")
                        .padding(.vertical, 6)
                        .padding(.horizontal, 12)
                        .background(ColorConstants.createGridButtonColor)
                        .foregroundColor(.white)
                        .cornerRadius(8)
                }
                // Button to save the current grid configuration as a project.
                Button(action: saveProject) {
                    Text("Save Project")
                        .padding(.vertical, 6)
                        .padding(.horizontal, 12)
                        .background(ColorConstants.createGridButtonColor)
                        .foregroundColor(.white)
                        .cornerRadius(8)
                }
            }
        }
    }
    
    private func isValidInput() -> Bool {
        if let rows = Int(m), let cols = Int(n) {
            return rows > 0 && cols > 0 && rows <= 50 && cols <= 50
        }
        return false
    }
    
    private func createGrid() {
        if let rows = Int(m), let cols = Int(n), isValidInput() {
            gridSize = GridSize(rows: rows, cols: cols)
            // Reset previously painted cells when creating a new grid.
            paintedCells = [:]
        }
    }
    
    private func resetGrid() {
        gridSize = nil
        m = ""
        n = ""
        zoomScale = 1.0
        paintedCells = [:]
    }
    
    private func saveProject() {
        guard let grid = gridSize else { return }
        // Convert paintedCells to a map of [Int: Project.ColorData]
        let projectPaintedCells = paintedCells.mapValues { color in
            Project.ColorData(color: color)
        }
        // Create a Project object (zoomScale is not saved per previous instructions)
        let project = Project(rows: grid.rows, cols: grid.cols, paintedCells: projectPaintedCells)
        if let jsonData = project.encodeToJSON() {
            // For demonstration purposes, print the JSON string.
            if let jsonString = String(data: jsonData, encoding: .utf8) {
                print("Saved Project JSON: \(jsonString)")
            }
        }
    }
}

struct StitchGrid: View {
    let rows: Int
    let cols: Int
    @Binding var selectedColor: Color
    @Binding var painted: [Int: Color]

    var body: some View {
        let gridItems = Array(repeating: GridItem(.flexible(), spacing: 2), count: cols)
        return LazyVGrid(columns: gridItems, spacing: 2) {
            ForEach(0 ..< (rows * cols), id: \.self) { index in
                Rectangle()
                    .fill(painted[index] ?? Color.gray.opacity(0.3))
                    .frame(height: 40)
                    .onTapGesture {
                        painted[index] = selectedColor
                    }
            }
        }
    }
}

struct GridScreen_Previews: PreviewProvider {
    static var previews: some View {
        GridScreen()
    }
}
