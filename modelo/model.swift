//
//  model.swift
//  Projeto_1
//
//  Created by Antonio Gilvan Costa Vieira Junior on 15/11/26.
//

import Foundation
import SwiftUI

typealias peg = Color

struct codebreaker {
    var certo: Code = Code(kind: .master)
    var tentativa: Code = Code(kind: .palpites)
    var tentativasantes: [Code] = [Code]()
    let escolhaspino: [peg] = [.red,.green,.blue,.yellow]
}


struct Code{
    var kind: tipo
    var pinos: [peg] = [.red,.green,.blue,.yellow]
    
    enum tipo{
        case master
        case palpites
        case tentativas
        case desconhecido
    }
}

