//
//  ContentView.swift
//  Projeto_1
//
//  Created by Antonio Gilvan Costa Vieira Junior on 11/09/26.
//

import SwiftUI

struct CodeBreakerView: View {
    let game = codebreaker()
    
    var body: some View {
        VStack{
            view(for: game.certo)
            view(for:game.tentativa)
        }
        .padding(20)
    }
}

func view(for code: Code) -> some View{
        HStack{
            ForEach(code.pinos.indices, id: \.self){
                index in
                RoundedRectangle(cornerRadius:10)
                    .aspectRatio(1, contentMode: .fit)
                    .foregroundStyle(code.pinos[index])
            }
            marcadores(matches:[.exato,.errado,.quase_exato,.errado])
        }
}



#Preview {
    CodeBreakerView()
}


