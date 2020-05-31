//
//  ConverterView.swift
//  Converter
//
//  Created by David Stribling on 25/04/2020.
//  Copyright © 2020 David Stribling. All rights reserved.
//

import SwiftUI

struct ConverterView: View {
    
    @State var g = 0.0
    @State var lb = 0.0
    @State var oz = 0.0
    @State var kg = 0.0
    @State var currentUnit = "grams"
    
    @State var input = 0.0
    
    var body: some View {
        
        VStack(spacing: 20) {
            HStack(spacing: 20) {
                Button(action: {
                    self.currentUnit = "grams"
                    self.UpdateValues()
                }) {
                    Text("grams")
                }
                Button(action: {
                    self.currentUnit = "kilograms"
                    self.UpdateValues()
                }) {
                    Text("kg")
                }
                Button(action: {
                    self.currentUnit = "pounds"
                    self.UpdateValues()
                }) {
                    Text("lbs")
                }
                Button(action: {
                    self.currentUnit = "ounces"
                    self.UpdateValues()
                }) {
                    Text("oz")
                }
            }
            
            HStack(spacing: 20) {
                Button(action: {
                    self.input = 100
                    self.UpdateValues()
                }) {
                    Text("100g")
                }
                Button(action: {
                    self.input = 325
                    self.UpdateValues()
                }) {
                    Text("325g")
                }
                Button(action: {
                    self.input = 1248
                    self.UpdateValues()
                }) {
                    Text("1248g")
                }
            }
            Text("Current input: \(input) \(currentUnit)")
                .fontWeight(.bold)
            Text("Grams: \(g)")
            Text("Pounds: \(lb)")
            Text("Ounces: \(oz)")
            Text("Kilograms \(kg)")
        }
        .font(.system(.title))
    }
    
    func UpdateValues() {
        self.g = self.convertTo(to: "grams")
        self.lb = self.convertTo(to: "pounds")
        self.oz = self.convertTo(to: "ounces")
        self.kg = self.convertTo(to: "kilograms")
    }
    
    func convertTo(to: String) -> Double {
        
        var constant = 1.0
        
        switch self.currentUnit {
        case "grams":
            if to == "kilograms" {
                constant = 0.001
            } else if to == "ounces" {
                constant = 0.035274
            } else if to == "pounds" {
                constant = 0.00220462
            }
        case "kilograms":
            if to == "grams" {
                constant = 1000
            } else if to == "ounces" {
                constant = 35.274
            } else if to == "pounds" {
                constant = 2.20462
            }
        case "ounces":
            if to == "grams" {
                constant = 28.3495
            } else if to == "kilograms" {
                constant = 0.0283495
            } else if to == "pounds" {
                constant = 0.0625
            }
        case "pounds":
            if to == "grams" {
                constant = 453.592
            } else if to == "kilograms" {
                constant = 0.453592
            } else if to == "ounces" {
                constant = 16
            }
        default:
            constant = 1.0
        }
        
        return constant * self.input
    }
    
}

struct ConverterView_Previews: PreviewProvider {
    static var previews: some View {
        ConverterView()
    }
}

