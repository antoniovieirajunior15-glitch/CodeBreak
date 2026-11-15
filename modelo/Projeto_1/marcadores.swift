//
//  marcadores.swift
//  Projeto_1
//
//  Created by Antonio Gilvan Costa Vieira Junior on 31/10/26.
//

import Foundation
import SwiftUI

enum match{
    case exato
    case errado
    case quase_exato
    
}

struct marcadores: View {
    var matches: [match]
    
    var body: some View {
        HStack{
            VStack{
                marcar(pino: 0)
                marcar(pino: 1)
            }
            VStack{
                marcar(pino: 2)
                marcar(pino: 3)
            }
        }
    }
    
    func marcar(pino: Int) -> some View {
        let numexato = matches.count{ $0 == .exato}
        let numerrado = matches.count{$0 != .errado}
        return Circle()
            .fill(numexato > pino ? Color.primary : Color.clear)
            .strokeBorder(numerrado > pino ? Color.primary : Color.clear, lineWidth:2)
            .aspectRatio(1 ,contentMode: .fit)
    }
}

#Preview{
    marcadores(matches: [.exato,.exato,.errado,.quase_exato])
}
