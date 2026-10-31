//
//  ContentView.swift
//  Projeto_1
//
//  Created by Antonio Gilvan Costa Vieira Junior on 11/09/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack{
            pinos(colors: [.red,.blue,.green,.yellow])
            pinos(colors: [.red,.blue,.green,.yellow])
            pinos(colors: [.red,.blue,.green,.red])
            
        }
        .padding(20)
        
    }
}

func pinos(colors: Array<Color>) -> some View{
        HStack{
            ForEach(colors.indices, id: \.self){
                index in
                Circle().foregroundStyle(colors[index])
            }
            HStack{
                VStack{
                    Circle()
                    Circle()
                    }
                VStack{
                    Circle()
                    Circle()
                }
            }
        }
}



#Preview {
    ContentView()
}


