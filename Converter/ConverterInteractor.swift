//
//  ConverterInteractor.swift
//  Converter
//
//  Created by David Stribling on 30/04/2020.
//  Copyright © 2020 David Stribling. All rights reserved.
//

protocol ConverterInteractor {
    func updateValues()
    func convertTo(to: String) -> Double
}

// MARK: - Implemetation

struct RealConverterInteractor: ConverterInteractor {

    func updateValues() {
        
    }
    
    func convertTo(to: String) -> Double {
        return 0.0
    }
    
}
