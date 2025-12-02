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
            // Display the custom grid view with zoom capabilities.
            StitchGrid(rows: size.rows, cols: size.cols, paintingColor: selectedColor)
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
        }
    }
    
    private func resetGrid() {
        gridSize = nil
        m = ""
        n = ""
        zoomScale = 1.0
    }
}

struct StitchGrid: View {
    let rows: Int
    let cols: Int
    let paintingColor: Color
    @State private var painted: Set<Int> = []

    var body: some View {
        let gridItems = Array(repeating: GridItem(.flexible(), spacing: 2), count: cols)
        return LazyVGrid(columns: gridItems, spacing: 2) {
            ForEach(0 ..< (rows * cols), id: \.self) { index in
                Rectangle()
                    .fill(painted.contains(index) ? paintingColor : Color.gray.opacity(0.3))
                    .frame(height: 40)
                    .onTapGesture {
                        if painted.contains(index) {
                            painted.remove(index)
                        } else {
                            painted.insert(index)
                        }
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
