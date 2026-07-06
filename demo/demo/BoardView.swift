//
//  BoardView.swift
//  demo
//
//  Created by Sem9 on 01/07/26.
//

import SwiftUI

struct BoardView: View {
    
    @State private var board: [Bool?] = Array(repeating: nil, count: 9)
    @State private var isXTurn = true
    
    
    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [.gray,.black,.gray],
                startPoint: .bottomLeading, endPoint: .topTrailing
            )
            VStack(spacing:20){
                Text("TIC-TAC-TOE").font(.largeTitle).bold().opacity(0.8)
                LazyVGrid(columns: columns, spacing: 20){
                    ForEach(0..<9, id:\.self){ index in
                        BoardCellView(value: board[index]){
                            handleTap(at: index)
                        }
                    }
                }
                .padding()

                Button("RESTART GAME"){
                    board = Array(repeating: nil, count: 9)
                    isXTurn = true
                }.foregroundStyle(.black)
                .font(.headline)
            }.background(.ultraThinMaterial.opacity(0.4)).cornerRadius(20)
            .padding()
        }.ignoresSafeArea()
    }
    
func handleTap(at index: Int){
        guard board[index] == nil else {return }
        board[index] = isXTurn
        isXTurn.toggle()
            }
}

struct BoardCellView: View {
    let value: Bool?
    let onTap: ()-> Void
    
    var body: some View {
        ZStack{
            Circle().fill(Color.gray).frame(width: 90, height: 90)
            if let value = value{
                Image(systemName: value ? "circle" : "x.circle")
                    .resizable()
                    .scaledToFit()
                    .frame(width:90, height:90)
                    .foregroundColor(.black)
            }
            
        }.onTapGesture {
            onTap()
        }
    }
}

#Preview {
    BoardView()
}
