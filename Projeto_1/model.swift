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
    var certo: Code
    var tentativa: Code
    var tentativasantes: [Code]
    var escolhaspino: [pinos]
}


struct code{
    var kind: tipo
    var pinos: [pinos]
    
    enum tipo{
        case master
        case palpites
        case tentativas
        case desconhecido
    }
}

