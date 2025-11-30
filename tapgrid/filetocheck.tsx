import { useState } from 'react';
import { Grid } from 'lucide-react';
import { StitchGrid } from './StitchGrid';

export function GridScreen() {
  const [m, setM] = useState('');
  const [n, setN] = useState('');
  const [gridSize, setGridSize] = useState<{ rows: number; cols: number } | null>(null);

  const handleCreateGrid = () => {
    const rows = parseInt(m);
    const cols = parseInt(n);
    
    if (rows > 0 && cols > 0 && rows <= 50 && cols <= 50) {
      setGridSize({ rows, cols });
    }
  };

  const resetGrid = () => {
    setGridSize(null);
    setM('');
    setN('');
  };

  return (
    <div className="max-w-4xl mx-auto min-h-screen bg-white">
      {/* Header */}
      <div className="bg-gradient-to-r from-pink-500 to-purple-500 px-6 py-8 text-white">
        <div className="flex items-center gap-3 mb-2">
          <Grid className="w-8 h-8" />
          <h1 className="text-2xl">Crochet Grid</h1>
        </div>
        <p className="text-pink-100">Create your stitch pattern grid</p>
      </div>

      <div className="p-6">
        {!gridSize ? (
          // Input Form
          <div className="max-w-md mx-auto space-y-6">
            <div>
              <label className="block text-gray-700 mb-2">
                Number of Rows (m)
              </label>
              <input
                type="number"
                value={m}
                onChange={(e) => setM(e.target.value)}
                placeholder="Enter rows"
                className="w-full px-4 py-3 border border-gray-300 rounded-xl focus:outline-none focus:ring-2 focus:ring-pink-500 focus:border-transparent"
                min="1"
                max="50"
              />
            </div>

            <div>
              <label className="block text-gray-700 mb-2">
                Number of Columns (n)
              </label>
              <input
                type="number"
                value={n}
                onChange={(e) => setN(e.target.value)}
                placeholder="Enter columns"
                className="w-full px-4 py-3 border border-gray-300 rounded-xl focus:outline-none focus:ring-2 focus:ring-pink-500 focus:border-transparent"
                min="1"
                max="50"
              />
            </div>

            <button
              onClick={handleCreateGrid}
              disabled={!m || !n || parseInt(m) <= 0 || parseInt(n) <= 0}
              className="w-full bg-gradient-to-r from-pink-500 to-purple-500 text-white py-3 rounded-xl disabled:opacity-50 disabled:cursor-not-allowed active:scale-95 transition-transform"
            >
              Create Grid
            </button>

            <div className="bg-purple-50 border border-purple-200 rounded-xl p-4 mt-4">
              <p className="text-sm text-purple-900">
                <strong>Tip:</strong> Click squares to color them, then drag to paint across the grid!
              </p>
            </div>
          </div>
        ) : (
          // Grid Display
          <div className="space-y-4">
            <div className="flex items-center justify-between flex-wrap gap-3">
              <div className="text-gray-600">
                <span className="text-pink-600">{gridSize.rows}</span> × <span className="text-purple-600">{gridSize.cols}</span> grid
              </div>
              <button
                onClick={resetGrid}
                className="px-4 py-2 bg-gray-100 text-gray-700 rounded-lg active:scale-95 transition-transform"
              >
                New Grid
              </button>
            </div>

            <StitchGrid rows={gridSize.rows} cols={gridSize.cols} />
          </div>
        )}
      </div>
    </div>
  );
}
