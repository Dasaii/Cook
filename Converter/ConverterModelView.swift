//
//  ConverterModelView.swift
//  Converter
//
//  Created by David Stribling on 17/05/2020.
//  Copyright © 2020 David Stribling. All rights reserved.
//

import SwiftUI
import Combine

class ConverterModelView: ObservableObject {
    @Published var input = "0"
    
    
    //@Published var unitsAll = unitData
    
    @Published var unitsAll: [Unit] {
        didSet {
            let encoder = JSONEncoder()
            if let encoded = try? encoder.encode(unitsAll) {
                UserDefaults.standard.set(encoded, forKey: "unitsAll")
            }
        }
    }
    
    //@Published var units = unitData
    
    @Published var units = unitData
    
    @Published var units2: [Unit] {
        didSet {
            let encoder = JSONEncoder()
            if let encoded = try? encoder.encode(units2) {
                UserDefaults.standard.set(encoded, forKey: "units2")
            }
        }
    }
    
    
    
    //@Published var units2 = [Unit]()
    @Published var unitsOff = [Unit]()
    
    @Published var unitGrid: [[Int]] = []
    
    @Published var activeIndex = 0
    
    @Published var keyboardShow = true
    @Published var changed: Bool = true
    
    @Published var firstNumber = 0.0
    @Published var secondNumber = 0.0
    @Published var operand = "+"
    @Published var isTypingNumber: Bool = false
    @Published var mathsInProgress: Bool = false
    @Published var isFraction: Bool = false
    @Published var decimal: Bool = false
    
    @Published var ingredients = ingredientData
    @Published var currentIngredient = 0
    
    @Published var currentTheme = 0
    @Published var themes = themeData
    @Published var currentColourSet = 0
    @Published var colourSets = colourSetData
    @Published var darkmode = "Automatic" //Not implemented

    
    
    @Published var regionCode: String = "US"
    
    let converter = ConverterClass()
    
    let defaults = UserDefaults.standard
    
    init() {
        
        let locale = Locale.current
        
        self.units2 = []
        
        self.regionCode = locale.regionCode!
        
        self.currentTheme = defaults.integer(forKey: "currentTheme")
        self.currentColourSet = defaults.integer(forKey: "currentColourSet")
                
        if let units2 = UserDefaults.standard.data(forKey: "units2") {
            let decoder = JSONDecoder()
            if let decoded = try? decoder.decode([Unit].self, from: units2) {
                self.units2 = decoded
            }
        }
        
        if let unitsAll = UserDefaults.standard.data(forKey: "unitsAll") {
            let decoder = JSONDecoder()
            if let decoded = try? decoder.decode([Unit].self, from: unitsAll) {
                self.unitsAll = decoded
                updateThemeColours()
                return
            }
        }
        if (locale.regionCode! == "UK") {
            self.unitsAll = unitData
        } else if (locale.regionCode! == "US") {
            self.unitsAll = unitDataUS
        } else if (locale.regionCode! == "AU") {
            self.unitsAll = unitDataAU
        } else {
            self.unitsAll = unitDataUS
        }
        updateThemeColours()

        
    }
    
    func updateThemeColours() {
        self.themes[0].background = self.colourSets[self.currentColourSet].colours
        self.themes[0].selectedUnitText = self.colourSets[self.currentColourSet].colours
        self.themes[1].selectedUnitBG = self.colourSets[self.currentColourSet].colours
        self.themes[1].inputText = self.colourSets[self.currentColourSet].colours
    }
    
    func UpdateValues() {
        
        var newInput: String
        
        
        if(isFraction) {
            if(!decimal) {
                newInput = self.input + String(".0")
            }
            else {
                newInput = self.input
            }
            let inputExpression = NSExpression(format: newInput)
            guard let newDouble = inputExpression.expressionValue(with: nil, context: nil) as? Double else { return }
            newInput = String("\(newDouble)")
            
        } else {
            newInput = self.input
        }
        
        for index in 0..<units.count {
            units[index].value = converter.convertUnit(from: units[activeIndex].unitText, fromType: units[activeIndex].type, to: units[index].unitText, toType: units[index].type, ingredientVal: self.ingredients[currentIngredient].value, value: newInput)
        }
        
        
    }
    
    func keyboardAction(_ action: String, _ num: String) {
        
        switch action {
            
        case "append":
            Append(num)
            
        case ".":
            Append(".")
            self.decimal = true
            
        case "clear":
            self.input = "0"
            self.UpdateValues()
            self.ResetCalc()
            
        case "back":
            if (self.input.suffix(1) == "."){
                self.input = String(self.input.dropLast())
                self.decimal = false
            } else if (self.input.suffix(1) == "/") {
                self.input = String(self.input.dropLast())
                self.isFraction = false
                self.UpdateValues()
            }
            else {
                self.input = String(self.input.dropLast())
                if (self.input == "" || self.input == "-") {
                    self.input = "0"
                    self.ResetCalc()
                    self.UpdateValues()
                }
                if (self.input.suffix(1) != "/") {
                    self.UpdateValues()
                }
                
            }
            
        case "fraction":
            Fraction()
            
        case "add":
            if mathsInProgress {
                Equals()
            }
            let number: String = ConvertFraction(self.input)
            
            self.mathsInProgress = true
            self.isTypingNumber = false
            self.isFraction = false
            self.operand = "+"
            if(number.suffix(1) == "/") {
                firstNumber = Double(number.dropLast())!
            }
            else {
                firstNumber = Double(number)!
            }
            
            
        case "subtract":
            if mathsInProgress {
                Equals()
            }
            let number: String = ConvertFraction(self.input)
            
            self.mathsInProgress = true
            self.isTypingNumber = false
            self.isFraction = false
            self.operand = "-"
            if(number.suffix(1) == "/") {
                firstNumber = Double(number.dropLast())!
            }
            else {
                firstNumber = Double(number)!
            }
            
            
            
        case "times":
            if mathsInProgress {
                Equals()
            }
            let number: String = ConvertFraction(self.input)
            
            self.mathsInProgress = true
            self.isTypingNumber = false
            self.isFraction = false
            self.operand = "*"
            if(number.suffix(1) == "/") {
                firstNumber = Double(number.dropLast())!
            }
            else {
                firstNumber = Double(number)!
            }
            
            
        case "divide":
            if mathsInProgress {
                Equals()
            }
            let number: String = ConvertFraction(self.input)
            
            self.mathsInProgress = true
            self.isTypingNumber = false
            self.isFraction = false
            self.operand = "/"
            if(number.suffix(1) == "/") {
                firstNumber = Double(number.dropLast())!
            }
            else {
                firstNumber = Double(number)!
            }
            
            
            
            
        case "equals":
            isTypingNumber = false
            Equals()
            
            
        default:
            break
            
        }
        
    }
    
    func Append(_ num: String) {
        
        if (num == ".") {
            if (self.input.suffix(1) == "/") {
                self.input = self.input + "0."
                self.decimal = true
            } else {
                if (num == "." && self.decimal) {
                    
                } else if (self.changed || !self.isTypingNumber) {
                    self.input = "0."
                    self.decimal = true
                    
                } else {
                    self.input = self.input + String(num)
                    self.decimal = true
                }
            }
        } else {
            if (self.changed || !self.isTypingNumber) {
                self.input = num
                self.decimal = false
            } else {
                if (self.input.count <= units[activeIndex].maxChar) {
                    self.input = self.input + String(num)
                }
            }
            self.UpdateValues()
        }
        self.changed = false
        
        if(self.input == "0") {
            self.isTypingNumber = false
        } else {
            self.isTypingNumber = true
        }
        
        
    }
    
    
    func ConvertFraction(_ num: String) -> String {
        var newNum: String = ""
        if(isFraction) {
            if(!decimal) {
                newNum = num + String(".0")
            }
            else {
                newNum = num
            }
            let inputExpression = NSExpression(format: newNum)
            guard let newDouble = inputExpression.expressionValue(with: nil, context: nil) as? Double else { return "0" }
            newNum = String("\(newDouble)")
            
            print(newNum)
        } else {
            newNum = num
        }
        
        return newNum
    }
    
    func Fraction() {
        if (changed) {
            self.input = "1/"
            self.isTypingNumber = true
            self.isFraction = true
            self.changed = false
        }
        else if (!self.isFraction) {
            self.isFraction = true
            self.isTypingNumber = true
            if (self.input == "0" || self.input == "0.0") {
                self.input = "1/"
                
            } else if (self.input.suffix(1) == ".") {
                self.input = self.input.dropLast() + String("/")
            } else {
                self.input = self.input + String("/")
            }
        }
    }
    
    func Equals() {
        let newDouble = ConvertFraction(self.input)
        var result = 0.0
        
        isFraction = false
        
        if (!mathsInProgress) {
            firstNumber = Double(newDouble)!
        } else {
            secondNumber = Double(newDouble)!
        }
        
        
        if operand == "+" {
            result = firstNumber + secondNumber
        }
        else if operand == "-" {
            result = firstNumber - secondNumber
        } else if operand == "*" {
            result = firstNumber * secondNumber
        } else if operand == "/" {
            result = firstNumber / secondNumber
        }
        
        let resultString = String("\(result)")
        if (resultString.suffix(2) == ".0") {
            self.input = String(resultString.dropLast(2))
        } else {
            self.input = resultString
        }
        
        self.UpdateValues()
        
        mathsInProgress = false
        
    }
    
    
    func ResetCalc() {
        self.mathsInProgress = false
        self.isTypingNumber = false
        self.decimal = false
        self.isFraction = false
        self.firstNumber = 0.0
        self.secondNumber = 0.0
        self.operand = "+"
    }
    
    
    func RefreshUnits() {
        
        _ = (0...self.units2.count-1).publisher
            .collect(2)
            .collect()
            .sink(receiveValue: { self.unitGrid = $0 })
        
        self.units = self.units2
    }
    
}


struct Unit: Identifiable, Codable {
    var id: Int
    var title: String
    var type: Int = 0
    var unitText: String
    var displayText: String
    var value: String
    //var color: Color
    var maxChar: Int = 6
    var maxDecimal: Int = 0
    var show: Bool = true
}

var unitData = [
    Unit(id: 0, title: "g", unitText: "grams", displayText: "grams", value: "0"),
    Unit(id: 1, title: "kg", unitText: "kilograms", displayText: "kilograms", value: "0", maxChar: 4),
    Unit(id: 2, title: "lb", unitText: "pounds", displayText: "pounds", value: "0", maxChar: 4),
    Unit(id: 3, title: "oz", unitText: "ounces", displayText: "ounces", value: "0", maxChar: 5),
    Unit(id: 4, title: "ml", type: 1, unitText: "millilitres", displayText: "millilitres", value: "0"),
    Unit(id: 5, title: "floz", type: 1, unitText: "fluidounces", displayText: "fluid ounces - uk", value: "0", maxChar: 5, show: false),
    Unit(id: 6, title: "pt", type: 1, unitText: "pints", displayText: "pints - uk", value: "0", maxChar: 4, show: false),
    Unit(id: 7, title: "cup", type: 1, unitText: "cups", displayText: "cups - uk", value: "0", maxChar: 4),
    Unit(id: 8, title: "qt", type: 1, unitText: "quarts", displayText: "quarts - uk", value: "0", show: false),
    Unit(id: 9, title: "ts", type: 1, unitText: "teaspoons", displayText: "teaspoons - uk", value: "0"),
    Unit(id: 10, title: "tbsp", type: 1, unitText: "tablespoons", displayText: "tablespoons - uk", value: "0"),
    Unit(id: 11, title: "floz", type: 1, unitText: "fluidounces_us", displayText: "fluid ounces - us", value: "0", maxChar: 5, show: false),
    Unit(id: 12, title: "pt", type: 1, unitText: "pints_us", displayText: "pints - us", value: "0", maxChar: 4, show: false),
    Unit(id: 13, title: "cup", type: 1, unitText: "cups_us", displayText: "cups - us", value: "0", maxChar: 4, show: false),
    Unit(id: 14, title: "qt", type: 1, unitText: "quarts_us", displayText: "liquid quarts - us", value: "0", show: false),
    Unit(id: 15, title: "ts", type: 1, unitText: "teaspoons_us", displayText: "teaspoons - us", value: "0", show: false),
    Unit(id: 16, title: "tbsp", type: 1, unitText: "tablespoons_us", displayText: "tablespoons - us", value: "0", show: false),
    Unit(id: 17, title: "floz", type: 1, unitText: "fluidounces_au", displayText: "fluid ounces - au", value: "0", maxChar: 5, show: false),
    Unit(id: 18, title: "pt", type: 1, unitText: "pints_au", displayText: "pints - au", value: "0", maxChar: 4, show: false),
    Unit(id: 19, title: "cup", type: 1, unitText: "cups_au", displayText: "cups - au", value: "0", maxChar: 4, show: false),
    Unit(id: 20, title: "ts", type: 1, unitText: "teaspoons_au", displayText: "teaspoons - au", value: "0", show: false),
    Unit(id: 21, title: "tbsp", type: 1, unitText: "tablespoons_au", displayText: "tablespoons - au", value: "0", show: false)
]

var unitDataUS = [
    Unit(id: 0, title: "g", unitText: "grams", displayText: "grams", value: "0"),
    Unit(id: 1, title: "kg", unitText: "kilograms", displayText: "kilograms", value: "0", maxChar: 4),
    Unit(id: 2, title: "lb", unitText: "pounds", displayText: "pounds", value: "0", maxChar: 4),
    Unit(id: 3, title: "oz", unitText: "ounces", displayText: "ounces", value: "0", maxChar: 5),
    Unit(id: 4, title: "ml", type: 1, unitText: "millilitres", displayText: "millilitres", value: "0"),
    Unit(id: 5, title: "floz", type: 1, unitText: "fluidounces", displayText: "fluid ounces - uk", value: "0", maxChar: 5, show: false),
    Unit(id: 6, title: "pt", type: 1, unitText: "pints", displayText: "pints - uk", value: "0", maxChar: 4, show: false),
    Unit(id: 7, title: "cup", type: 1, unitText: "cups", displayText: "cups - uk", value: "0", maxChar: 4, show: false),
    Unit(id: 8, title: "qt", type: 1, unitText: "quarts", displayText: "quarts - uk", value: "0", show: false),
    Unit(id: 9, title: "ts", type: 1, unitText: "teaspoons", displayText: "teaspoons - uk", value: "0", show: false),
    Unit(id: 10, title: "tbsp", type: 1, unitText: "tablespoons", displayText: "tablespoons - uk", value: "0", show: false),
    Unit(id: 11, title: "floz", type: 1, unitText: "fluidounces_us", displayText: "fluid ounces - us", value: "0", maxChar: 5, show: false),
    Unit(id: 12, title: "pt", type: 1, unitText: "pints_us", displayText: "pints - us", value: "0", maxChar: 4, show: false),
    Unit(id: 13, title: "cup", type: 1, unitText: "cups_us", displayText: "cups - us", value: "0", maxChar: 4),
    Unit(id: 14, title: "qt", type: 1, unitText: "quarts_us", displayText: "liquid quarts - us", value: "0", show: false),
    Unit(id: 15, title: "ts", type: 1, unitText: "teaspoons_us", displayText: "teaspoons - us", value: "0"),
    Unit(id: 16, title: "tbsp", type: 1, unitText: "tablespoons_us", displayText: "tablespoons - us", value: "0"),
    Unit(id: 17, title: "floz", type: 1, unitText: "fluidounces_au", displayText: "fluid ounces - au", value: "0", maxChar: 5, show: false),
    Unit(id: 18, title: "pt", type: 1, unitText: "pints_au", displayText: "pints - au", value: "0", maxChar: 4, show: false),
    Unit(id: 19, title: "cup", type: 1, unitText: "cups_au", displayText: "cups - au", value: "0", maxChar: 4, show: false),
    Unit(id: 20, title: "ts", type: 1, unitText: "teaspoons_au", displayText: "teaspoons - au", value: "0", show: false),
    Unit(id: 21, title: "tbsp", type: 1, unitText: "tablespoons_au", displayText: "tablespoons - au", value: "0", show: false)
]

var unitDataAU = [
    Unit(id: 0, title: "g", unitText: "grams", displayText: "grams", value: "0"),
    Unit(id: 1, title: "kg", unitText: "kilograms", displayText: "kilograms", value: "0", maxChar: 4),
    Unit(id: 2, title: "lb", unitText: "pounds", displayText: "pounds", value: "0", maxChar: 4),
    Unit(id: 3, title: "oz", unitText: "ounces", displayText: "ounces", value: "0", maxChar: 5),
    Unit(id: 4, title: "ml", type: 1, unitText: "millilitres", displayText: "millilitres", value: "0"),
    Unit(id: 5, title: "floz", type: 1, unitText: "fluidounces", displayText: "fluid ounces - uk", value: "0", maxChar: 5, show: false),
    Unit(id: 6, title: "pt", type: 1, unitText: "pints", displayText: "pints - uk", value: "0", maxChar: 4, show: false),
    Unit(id: 7, title: "cup", type: 1, unitText: "cups", displayText: "cups - uk", value: "0", maxChar: 4, show: false),
    Unit(id: 8, title: "qt", type: 1, unitText: "quarts", displayText: "quarts - uk", value: "0", show: false),
    Unit(id: 9, title: "ts", type: 1, unitText: "teaspoons", displayText: "teaspoons - uk", value: "0", show: false),
    Unit(id: 10, title: "tbsp", type: 1, unitText: "tablespoons", displayText: "tablespoons - uk", value: "0", show: false),
    Unit(id: 11, title: "floz", type: 1, unitText: "fluidounces_us", displayText: "fluid ounces - us", value: "0", maxChar: 5, show: false),
    Unit(id: 12, title: "pt", type: 1, unitText: "pints_us", displayText: "pints - us", value: "0", maxChar: 4, show: false),
    Unit(id: 13, title: "cup", type: 1, unitText: "cups_us", displayText: "cups - us", value: "0", maxChar: 4, show: false),
    Unit(id: 14, title: "qt", type: 1, unitText: "quarts_us", displayText: "liquid quarts - us", value: "0", show: false),
    Unit(id: 15, title: "ts", type: 1, unitText: "teaspoons_us", displayText: "teaspoons - us", value: "0", show: false),
    Unit(id: 16, title: "tbsp", type: 1, unitText: "tablespoons_us", displayText: "tablespoons - us", value: "0", show: false),
    Unit(id: 17, title: "floz", type: 1, unitText: "fluidounces_au", displayText: "fluid ounces - au", value: "0", maxChar: 5, show: false),
    Unit(id: 18, title: "pt", type: 1, unitText: "pints_au", displayText: "pints - au", value: "0", maxChar: 4, show: false),
    Unit(id: 19, title: "cup", type: 1, unitText: "cups_au", displayText: "cups - au", value: "0", maxChar: 4),
    Unit(id: 20, title: "ts", type: 1, unitText: "teaspoons_au", displayText: "teaspoons - au", value: "0"),
    Unit(id: 21, title: "tbsp", type: 1, unitText: "tablespoons_au", displayText: "tablespoons - au", value: "0")
]

struct Ingredient: Identifiable {
    var id = UUID()
    var title: String
    var description: String = ""
    var value: Double
    var emoji: String = ""
}

var ingredientData = [
    Ingredient(title: "Water", value: 1, emoji: "💧"),
    Ingredient(title: "Flour", value: 0.507, emoji: "🌸"),
    Ingredient(title: "Almond flour", value: 0.406, emoji: "🌼"),
    Ingredient(title: "Corn starch ", value: 0.507, emoji: "🌽"),
    Ingredient(title: "Brown sugar", value: 0.93, emoji: "🍭"),
    Ingredient(title: "Sugar", value: 0.845, emoji: "🍭"),
    Ingredient(title: "Icing sugar", value: 0.528, emoji: "🍰"),
    Ingredient(title: "Powdered sugar", value: 0.473, emoji: "🍰"),
    Ingredient(title: "Salt", value: 1.217, emoji: "🧂"),
    Ingredient(title: "Milk", value: 1.03, emoji: "🥛"),
    Ingredient(title: "Cream", value: 1.014, emoji: "🐄"),
    Ingredient(title: "Butter", value: 0.955, emoji: "🧈"),
    Ingredient(title: "Olive oil", value: 0.9, emoji: "🛢"),
    Ingredient(title: "Rice", value: 0.85, emoji: "🍚"),
    Ingredient(title: "Oats", value: 0.659, emoji: "🌾"),
    Ingredient(title: "Honey", value: 1.437, emoji: "🍯"),
    Ingredient(title: "Maple Syrup", value: 1.32, emoji: "🍁"),
    Ingredient(title: "Nutella", value: 1.26, emoji: "🍫"),
    Ingredient(title: "Jam", value: 1.33, emoji: "🍓"),
]

struct Theme: Identifiable {
    var id = UUID()
    var title: String
    var image: String
    var background: [Color]
    var selectedUnitBG: [Color]
    var selectedUnitText: [Color]
    var unitBG: Color
    var unitText: Color
    var inputText: [Color]
    var ingredientBG: Color
    var cursor: Color
}

struct ColourSet: Identifiable {
    var id = UUID()
    var title: String
    var colours: [Color]
}

var colourSetData = [
    ColourSet(title: "Rainbow", colours:  [Color(#colorLiteral(red: 0.8823529412, green: 0.2705882353, blue: 0.2705882353, alpha: 1)), Color(#colorLiteral(red: 0.8941176471, green: 0.4862745098, blue: 0.1215686275, alpha: 1)), Color(#colorLiteral(red: 0.8588235294, green: 0.6549019608, blue: 0.03921568627, alpha: 1)), Color(#colorLiteral(red: 0.1529411765, green: 0.6823529412, blue: 0.3764705882, alpha: 1)), Color(#colorLiteral(red: 0.1764705882, green: 0.6117647059, blue: 0.8588235294, alpha: 1)), Color(#colorLiteral(red: 0.5647058824, green: 0.3176470588, blue: 0.8784313725, alpha: 1)), Color(#colorLiteral(red: 0.8470588235, green: 0.2274509804, blue: 0.7490196078, alpha: 1))]),
    ColourSet(title: "Misery", colours:  [Color(#colorLiteral(red: 0.2549019754, green: 0.2745098174, blue: 0.3019607961, alpha: 1)), Color(#colorLiteral(red: 0.501960814, green: 0.501960814, blue: 0.501960814, alpha: 1)), Color(#colorLiteral(red: 0.6000000238, green: 0.6000000238, blue: 0.6000000238, alpha: 1))]),
    ColourSet(title: "Just red", colours:  [Color(#colorLiteral(red: 0.8823529412, green: 0.2705882353, blue: 0.2705882353, alpha: 1))]),
    ColourSet(title: "Just orange", colours:  [Color(#colorLiteral(red: 0.8941176471, green: 0.4862745098, blue: 0.1215686275, alpha: 1))]),
    ColourSet(title: "Just yellow", colours:  [Color(#colorLiteral(red: 0.8588235294, green: 0.6549019608, blue: 0.03921568627, alpha: 1))]),
    ColourSet(title: "Just green", colours:  [Color(#colorLiteral(red: 0.1529411765, green: 0.6823529412, blue: 0.3764705882, alpha: 1))]),
    ColourSet(title: "Just blue", colours:  [Color(#colorLiteral(red: 0.1764705882, green: 0.6117647059, blue: 0.8588235294, alpha: 1))]),
    ColourSet(title: "Just purple", colours:  [Color(#colorLiteral(red: 0.5647058824, green: 0.3176470588, blue: 0.8784313725, alpha: 1))]),
    ColourSet(title: "Just pink", colours:  [Color(#colorLiteral(red: 0.8470588235, green: 0.2274509804, blue: 0.7490196078, alpha: 1))]),
    ColourSet(title: "Just light pink", colours:  [Color(#colorLiteral(red: 0.9098039269, green: 0.4784313738, blue: 0.6431372762, alpha: 1))])
]
   
var themeData = [
    Theme(
        title: "Bright",
        image: "bright",
        background: colourSetData[0].colours,
        selectedUnitBG: [Color.white],
        selectedUnitText: colourSetData[0].colours,
        unitBG: Color.white.opacity(0.2),
        unitText: Color.white,
        inputText: [Color.white],
        ingredientBG: Color.white.opacity(0.4),
        cursor: Color(.white)
    ),
    Theme(
        title: "Minimal",
        image: "minimal",
        background: [Color(.systemBackground)],
        selectedUnitBG: colourSetData[0].colours,
        selectedUnitText: [Color(.white)],
        unitBG: Color(.systemGray6),
        unitText: Color(.secondaryLabel),
        inputText: colourSetData[0].colours,
        ingredientBG: Color(.systemGray6),
        cursor: Color(.label)
    )
]

struct Key: Identifiable {
    var id = UUID()
    var icon: String = ""
    var text: String
    var action: String = "append"
    var wide: Bool = false
    var showIcon: Bool = false
    var iconText: String = ""
    var hasImage: Bool = false
}

var keyboardData = [
    Key(text: "7"),
    Key(text: "8"),
    Key(text: "9"),
    Key(text: "<", action: "back", showIcon: true, iconText: "delete.left.fill"),
    Key(text: "C", action: "clear"),
    Key(text: "4"),
    Key(text: "5"),
    Key(text: "6"),
    Key(text: "*", action: "times", showIcon: true, iconText: "multiply"),
    Key(text: "/", action:"divide", showIcon: true, iconText: "divide"),
    Key(text: "1"),
    Key(text: "2"),
    Key(text: "3"),
    Key(text: "+", action: "add", showIcon: true, iconText: "plus"),
    Key(text: "-", action:"subtract", showIcon: true, iconText: "minus"),
    Key(text: "0"),
    Key(text: ".", action: "."),
    Key(text: "1/X", action: "fraction", showIcon: true, iconText: "fractionicon", hasImage: true),
    Key(text: "=", action: "equals", wide: true, showIcon: true, iconText: "equal")
]
