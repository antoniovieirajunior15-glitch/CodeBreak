//
//  ContentView.swift
//  Projeto_1
//
//  Created by Antonio Gilvan Costa Vieira Junior on 11/09/26.
//

import SwiftUI

struct CodeBreakerView: View {
    let game: codebreaker = codebreaker()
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
                RoundedRectangle(cornerRadius:10)
                    .aspectRatio(1, contentMode: .fit)
                    .foregroundStyle(colors[index])
            }
            marcadores(matches:[.exato,.errado,.quase_exato,.errado])
        }
}



#Preview {
    CodeBreakerView()
}


