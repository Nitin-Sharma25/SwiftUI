//
//  ContentView.swift
//  demo
//
//  Created by Sem9 on 23/06/26.
//

import SwiftUI

struct ContentView: View {

    private let columns = Array(repeating: GridItem(.flexible(),spacing:10),count: 3)
    var body: some View {
        ZStack{
            LinearGradient(
                colors: [.mint,.purple,.blue],
                startPoint: .bottomLeading, endPoint: .topTrailing
            )
            LazyVGrid(columns: columns, spacing: 30){
                ForEach(0..<9, id: \.self){index in
                    CellView(onTap: {}, isTick: true)
                    }
                }
            }   .ignoresSafeArea()
    }
}

struct CellView: View {
    var onTap: (() -> Void)?
    var isTick: Bool
    var body: some View {
        HStack{
            ZStack{
                Circle().frame(width: 100, height: 100, alignment: .center).foregroundStyle(.black).opacity(0.4)
                Image(systemName: isTick ? "x.circle" : "circle")
                    .resizable().frame(width: 100,height: 100,alignment: .center).foregroundStyle(.white)
                    .onTapGesture {
                        
                    }
            }
            
        }
    }
}
#Preview {
    ContentView()
}
