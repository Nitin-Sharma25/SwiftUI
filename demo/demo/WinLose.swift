//
//  WinLose.swift
//  demo
//
//  Created by Sem9 on 06/07/26.
//

import SwiftUI
import AVFoundation

enum WinLineType {
    case horizontal(row: Int)
    case vertical(column: Int)
    case diagonalLeftToRight
    case diagonalRightToLeft
}

struct WinLose: View {
    
    @State private var board: [Bool?] = Array(repeating: nil, count: 9)
    @State private var isXTurn = true
    @State private var winningLine: WinLineType? = nil
    
    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [.gray, .black, .gray],
                startPoint: .bottomLeading, endPoint: .topTrailing
            )
            VStack(spacing: 20) {
                Text("TIC-TAC-TOE").font(.largeTitle).bold().opacity(0.8)
                
                GeometryReader { geometry in
                    ZStack {
                        LazyVGrid(columns: columns, spacing: 20) {
                            ForEach(0..<9, id: \.self) { index in
                                WinLoseView(value: board[index]) {
                                    handleTap(at: index)
                                }
                            }
                        }
                   
                        if let line = winningLine {
                            WinningLineOverlay(type: line, size: geometry.size)
                                .stroke(Color.black, lineWidth: 5)
                                .transition(.opacity)
                        }
                    }
                }
                .frame(height: 310)
                .padding()

                Button("RESTART GAME") {
                    board = Array(repeating: nil, count: 9)
                    isXTurn = true
                    winningLine = nil
                }
                .foregroundStyle(.black)
                .font(.headline)
            }
            .background(.ultraThinMaterial.opacity(0.4)).cornerRadius(20)
            .padding()
        }
        .ignoresSafeArea()
    }
    
    func handleTap(at index: Int) {
       
        guard board[index] == nil && winningLine == nil else { return }
        board[index] = isXTurn
        
       
        if let line = checkForWin() {
            withAnimation(.easeOut(duration: 0.3)) {
                winningLine = line
            }
        } else {
            isXTurn.toggle()
        }
    }
    
    
    func checkForWin() -> WinLineType? {
        let winPatterns: [(indices: [Int], type: WinLineType)] = [
            ([0, 1, 2], .horizontal(row: 0)),
            ([3, 4, 5], .horizontal(row: 1)),
            ([6, 7, 8], .horizontal(row: 2)),
            ([0, 3, 6], .vertical(column: 0)),
            ([1, 4, 7], .vertical(column: 1)),
            ([2, 5, 8], .vertical(column: 2)),
            ([0, 4, 8], .diagonalLeftToRight),
            ([2, 4, 6], .diagonalRightToLeft)
        ]
        
        for pattern in winPatterns {
            let p = pattern.indices
            if let first = board[p[0]], first == board[p[1]], first == board[p[2]] {
                return pattern.type
            }
        }
        return nil
    }
}

struct WinningLineOverlay: Shape {
    let type: WinLineType
    let size: CGSize
    
    func path(in rect: CGRect) -> Path {
        var path = Path()
        let rowHeight = size.height / 3
        let colWidth = size.width / 3
        
        switch type {
        case .horizontal(let row):
            let y = (CGFloat(row) * rowHeight) + (rowHeight / 2)
            path.move(to: CGPoint(x: 10, y: y))
            path.addLine(to: CGPoint(x: size.width - 10, y: y))
            
        case .vertical(let column):
            let x = (CGFloat(column) * colWidth) + (colWidth / 2)
            path.move(to: CGPoint(x: x, y: 10))
            path.addLine(to: CGPoint(x: x, y: size.height - 10))
            
        case .diagonalLeftToRight:
            path.move(to: CGPoint(x: 10, y: 10))
            path.addLine(to: CGPoint(x: size.width - 10, y: size.height - 10))
            
        case .diagonalRightToLeft:
            path.move(to: CGPoint(x: size.width - 10, y: 10))
            path.addLine(to: CGPoint(x: 10, y: size.height - 10))
        }
        
        return path
    }
}

struct WinLoseView: View {
    let value: Bool?
    let onTap: () -> Void
    
    var body: some View {
        ZStack {
            Circle().fill(Color.gray).frame(width: 90, height: 90)
            if let value = value {
                Image(systemName: value ? "circle" : "x.circle")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 60, height: 60)
                    .foregroundColor(.black)
            }
        }
        .onTapGesture {
            onTap()
        }
    }
}

#Preview {
    WinLose()
}
