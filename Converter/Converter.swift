//
//  Converter.swift
//  Converter
//
//  Created by David Stribling on 30/04/2020.
//  Copyright © 2020 David Stribling. All rights reserved.
//

import Foundation
import SwiftUI

class ConverterClass {
    
    
    func convertUnit(from: String, fromType: Int, to: String, toType: Int, ingredientVal: Double = 1, value: String) -> String {
        
        var returnValue = ""
        
        switch fromType {
            
        case 0:
            if toType == 0 {
                returnValue = convertWeight(from: from, to: to, value: value)
            }
            else if toType == 1 {
                returnValue = convertUnitToVolume(from: from, to: to, ingredientValue: ingredientVal, value: value)
            }
            
        case 1:
            if toType == 0 {
                returnValue = convertUnitToWeight(from: from, to: to, ingredientValue: ingredientVal, value: value)
            }
            else if toType == 1 {
                returnValue = convertVolume(from: from, to: to, value: value)
            }
            
        default:
            break
            
        }
        
        return returnValue
        
    }
    
    
    
    func convertWeight(from: String, to: String, value: String) -> String {
        var constant = 1.0
        let valueNum = Double(value)!
        
        switch from {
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
        
        return String("\(constant * valueNum)")
    }
    
    func convertVolume(from: String, to: String, value: String) -> String {
        var constant = 1.0
        guard let valueNum = Double(value) else { return "0"}
        
        switch from {
        case "millilitres":
            if to == "fluidounces" {
                constant = 0.0351951
            } else if to == "pints" {
                constant = 0.00211338
            } else if to == "cups" {
                constant = 0.00351951
            } else if to == "quarts" {
                constant = 0.000879877
            } else if to == "tablespoons" {
                constant = 0.0563121
            } else if to == "teaspoons" {
                constant = 0.202884
            } else if to == "fluidounces_us" {
                constant = 0.033814
            } else if to == "pints_us" {
                constant = 0.00211338
            } else if to == "cups_us" {
                constant = 0.00416667
            } else if to == "quarts_us" {
                constant = 0.00105669
            } else if to == "tablespoons_us" {
                constant = 0.067628
            } else if to == "teaspoons_us" {
                constant = 0.202884
            } else if to == "pints_au" {
                constant = 0.0018
            } else if to == "cups_au" {
                constant = 0.004
            } else if to == "tablespoons_au" {
                constant = 0.05
            } else if to == "teaspoons_au" {
                constant = 0.2
            }
        case "fluid ounces":
            if to == "millilitres" {
                constant = 28.4131
            } else if to == "pints" {
                constant = 0.05
            } else if to == "cups" {
                constant = 0.1
            } else if to == "quarts" {
                constant = 0.025
            } else if to == "tablespoons" {
                constant = 1.6
            } else if to == "teaspoons" {
                constant = 4.8
            } else if to == "fluidounces_us" {
                constant = 0.96076
            } else if to == "pints_us" {
                constant = 0.0600475
            } else if to == "cups_us" {
                constant = 1.20095
            } else if to == "quarts_us" {
                constant = 0.0300237
            } else if to == "tablespoons_us" {
                constant = 1.92152
            } else if to == "teaspoons_us" {
                constant = 5.76456
            } else if to == "pints_au" {
                constant = 0.0498475439
            } else if to == "cups_au" {
                constant = 0.1136524
            } else if to == "tablespoons_au" {
                constant = 1.420655
            } else if to == "teaspoons_au" {
                constant = 5.68262
            }
        case "pints":
            if to == "fluid ounces" {
                constant = 19.2152
            } else if to == "millilitres" {
                constant = 568.261
            } else if to == "cups" {
                constant = 2
            } else if to == "quarts" {
                constant = 0.5
            } else if to == "tablespoons" {
                constant = 32
            } else if to == "teaspoons" {
                constant = 96
            } else if to == "fluidounces_us" {
                constant = 19.2152
            } else if to == "pints_us" {
                constant = 1.20095
            } else if to == "cups_us" {
                constant = 2.4019
            } else if to == "quarts_us" {
                constant = 0.600475
            } else if to == "tablespoons_us" {
                constant = 38.4304
            } else if to == "teaspoons_us" {
                constant = 115.291
            } else if to == "pints_au" {
                constant = 0.9964912281
            } else if to == "cups_au" {
                constant = 2.27304
            } else if to == "tablespoons_au" {
                constant = 28.413
            } else if to == "teaspoons_au" {
                constant = 113.652
            }
        case "cups":
            if to == "fluid ounces" {
                constant = 10
            } else if to == "pints" {
                constant = 0.5
            } else if to == "millilitres" {
                constant = 284.131
            } else if to == "quarts" {
                constant = 0.25
            } else if to == "tablespoons" {
                constant = 16
            } else if to == "teaspoons" {
                constant = 48
            } else if to == "fluidounces_us" {
                constant = 9.6076
            } else if to == "pints_us" {
                constant = 0.600475
            } else if to == "cups_us" {
                constant = 1.20095
            } else if to == "quarts_us" {
                constant = 0.300237
            } else if to == "tablespoons_us" {
                constant = 19.2152
            } else if to == "teaspoons_us" {
                constant = 57.6456
            } else if to == "pints_au" {
                constant = 0.498473685
            } else if to == "cups_au" {
                constant = 1.13652
            } else if to == "tablespoons_au" {
                constant = 14.2065
            } else if to == "teaspoons_au" {
                constant = 56.826
            }
        case "quarts":
            if to == "fluid ounces" {
                constant = 40
            } else if to == "pints" {
                constant = 2
            } else if to == "cups" {
                constant = 4
            } else if to == "millilitres" {
                constant = 1136.52
            } else if to == "tablespoons" {
                constant = 64
            } else if to == "teaspoons" {
                constant = 192
            } else if to == "fluidounces_us" {
                constant = 38.4304
            } else if to == "pints_us" {
                constant = 2.4019
            } else if to == "cups_us" {
                constant = 4.8038
            } else if to == "quarts_us" {
                constant = 1.20095
            } else if to == "tablespoons_us" {
                constant = 76.8608
            } else if to == "teaspoons_us" {
                constant = 230.582
            } else if to == "pints_au" {
                constant = 1.9939
            } else if to == "cups_au" {
                constant = 4.5461
            } else if to == "tablespoons_au" {
                constant = 56.826125
            } else if to == "teaspoons_au" {
                constant = 227.3045
            }
        case "tablespoons":
            if to == "fluid ounces" {
                constant = 0.625
            } else if to == "pints" {
                constant = 0.03125
            } else if to == "cups" {
                constant = 0.0625
            } else if to == "quarts" {
                constant = 0.015625
            } else if to == "millilitres" {
                constant = 17.7582
            } else if to == "teaspoons" {
                constant = 3
            } else if to == "fluidounces_us" {
                constant = 0.600475
            } else if to == "pints_us" {
                constant = 0.0375297
            } else if to == "cups_us" {
                constant = 0.0750594
            } else if to == "quarts_us" {
                constant = 0.0187649
            } else if to == "tablespoons_us" {
                constant = 1.20095
            } else if to == "teaspoons_us" {
                constant = 3.60285
            } else if to == "pints_au" {
                constant = 0.0311547369
            } else if to == "cups_au" {
                constant = 0.0710328
            } else if to == "tablespoons_au" {
                constant = 0.88791
            } else if to == "teaspoons_au" {
                constant = 3.55164
            }
        case "teaspoons":
            if to == "fluid ounces" {
                constant = 0.208333
            } else if to == "pints" {
                constant = 0.0104167
            } else if to == "cups" {
                constant = 0.0208333
            } else if to == "quarts" {
                constant = 0.00520834
            } else if to == "tablespoons" {
                constant = 0.333333
            } else if to == "millilitres" {
                constant = 5.91939
            } else if to == "fluidounces_us" {
                constant = 0.200158
            } else if to == "pints_us" {
                constant = 0.0125099
            } else if to == "cups_us" {
                constant = 0.0250198
            } else if to == "quarts_us" {
                constant = 0.00156374
            } else if to == "tablespoons_us" {
                constant = 0.400317
            } else if to == "teaspoons_us" {
                constant = 1.20095
            } else if to == "pints_au" {
                constant = 0.0103849123
            } else if to == "cups_au" {
                constant = 0.0236776
            } else if to == "tablespoons_au" {
                constant = 0.29597
            } else if to == "teaspoons_au" {
                constant = 1.18388
            }
        case "fluidounces_us":
            if to == "fluidounces" {
                constant = 1.04084
            } else if to == "pints" {
                constant = 0.0520421
            } else if to == "cups" {
                constant = 0.104084
            } else if to == "quarts" {
                constant = 0.0260211
            } else if to == "tablespoons" {
                constant = 1.66535
            } else if to == "teaspoons" {
                constant = 4.99604
            } else if to == "millilitres" {
                constant = 29.5735
            } else if to == "pints_us" {
                constant = 0.0625
            } else if to == "cups_us" {
                constant = 0.125
            } else if to == "quarts_us" {
                constant = 0.03125
            } else if to == "tablespoons_us" {
                constant = 2
            } else if to == "teaspoons_us" {
                constant = 6
            } else if to == "pints_au" {
                constant = 0.05188334
            } else if to == "cups_au" {
                constant = 0.118294
            } else if to == "tablespoons_au" {
                constant = 1.478675
            } else if to == "teaspoons_au" {
                constant = 5.9147
            }
        case "pints_us":
            if to == "fluidounces" {
                constant = 16.6535
            } else if to == "pints" {
                constant = 0.832674
            } else if to == "cups" {
                constant = 1.66535
            } else if to == "quarts" {
                constant = 0.416337
            } else if to == "tablespoons" {
                constant = 26.6456
            } else if to == "teaspoons" {
                constant = 79.9367
            } else if to == "fluidounces_us" {
                constant = 16
            } else if to == "millilitres" {
                constant = 473.176
            } else if to == "cups_us" {
                constant = 2
            } else if to == "quarts_us" {
                constant = 0.5
            } else if to == "tablespoons_us" {
                constant = 32
            } else if to == "teaspoons_us" {
                constant = 96
            } else if to == "pints_au" {
                constant = 0.83013333
            } else if to == "cups_au" {
                constant = 1.892704
            } else if to == "tablespoons_au" {
                constant = 23.6588
            } else if to == "teaspoons_au" {
                constant = 94.6352
            }
        case "cups_us":
            if to == "fluidounces" {
                constant = 8.32674
            } else if to == "pints" {
                constant = 0.416337
            } else if to == "cups" {
                constant = 0.832674
            } else if to == "quarts" {
                constant = 0.208169
            } else if to == "tablespoons" {
                constant = 13.3228
            } else if to == "teaspoons" {
                constant = 39.9683
            } else if to == "fluidounces_us" {
                constant = 8
            } else if to == "pints_us" {
                constant = 0.5
            } else if to == "millilitres" {
                constant = 236.588
            } else if to == "quarts_us" {
                constant = 0.25
            } else if to == "tablespoons_us" {
                constant = 16
            } else if to == "teaspoons_us" {
                constant = 48
            } else if to == "pints_au" {
                constant = 0.4210526316
            } else if to == "cups_au" {
                constant = 0.96
            } else if to == "tablespoons_au" {
                constant = 12
            } else if to == "teaspoons_au" {
                constant = 48
            }
        case "quarts_us":
            if to == "fluidounces" {
                constant = 33.307
            } else if to == "pints" {
                constant = 1.66535
            } else if to == "cups" {
                constant = 3.3307
            } else if to == "quarts" {
                constant = 0.832674
            } else if to == "tablespoons" {
                constant = 53.2911
            } else if to == "teaspoons" {
                constant = 159.873
            } else if to == "fluidounces_us" {
                constant = 32
            } else if to == "pints_us" {
                constant = 2
            } else if to == "cups_us" {
                constant = 4
            } else if to == "millilitres" {
                constant = 946.353
            } else if to == "tablespoons_us" {
                constant = 64
            } else if to == "teaspoons_us" {
                constant = 192
            } else if to == "pints_au" {
                constant = 1.660268334
            } else if to == "cups_au" {
                constant = 3.7854118
            } else if to == "tablespoons_au" {
                constant = 47.3176475
            } else if to == "teaspoons_au" {
                constant = 189.27059
            }
        case "tablespoons_us":
            if to == "fluidounces" {
                constant = 0.520421
            } else if to == "pints" {
                constant = 0.0260211
            } else if to == "cups" {
                constant = 0.0520421
            } else if to == "quarts" {
                constant = 0.0130105
            } else if to == "tablespoons" {
                constant = 0.832674
            } else if to == "teaspoons" {
                constant = 2.49802
            } else if to == "fluidounces_us" {
                constant = 0.5
            } else if to == "pints_us" {
                constant = 0.03125
            } else if to == "cups_us" {
                constant = 0.0625
            } else if to == "quarts_us" {
                constant = 0.015625
            } else if to == "millilitres" {
                constant = 14.7868
            } else if to == "teaspoons_us" {
                constant = 3
            } else if to == "pints_au" {
                constant = 0.0259417544
            } else if to == "cups_au" {
                constant = 0.0591472
            } else if to == "tablespoons_au" {
                constant = 0.73934
            } else if to == "teaspoons_au" {
                constant = 2.95736
            }
        case "teaspoons_us":
            if to == "fluidounces" {
                constant = 0.173474
            } else if to == "pints" {
                constant = 0.00867369
            } else if to == "cups" {
                constant = 0.0173474
            } else if to == "quarts" {
                constant = 0.00433684
            } else if to == "tablespoons" {
                constant = 0.277558
            } else if to == "teaspoons" {
                constant = 0.832674
            } else if to == "fluidounces_us" {
                constant = 0.1666667
            } else if to == "pints_us" {
                constant = 0.0104167
            } else if to == "cups_us" {
                constant = 0.0208333
            } else if to == "quarts_us" {
                constant = 0.00520833
            } else if to == "tablespoons_us" {
                constant = 0.33333333
            } else if to == "millilitres" {
                constant = 4.92892
            } else if to == "pints_au" {
                constant = 0.0086472281
            } else if to == "cups_au" {
                constant = 0.01971568
            } else if to == "tablespoons_au" {
                constant = 0.246446
            } else if to == "teaspoons_au" {
                constant = 0.985784
            }
        case "pints_au":
            if to == "fluidounces" {
                constant = 19.2740122069
            } else if to == "pints" {
                constant = 1.0030619787
            } else if to == "cups" {
                constant = 2.0061239574
            } else if to == "quarts" {
                constant = 0.5015298862
            } else if to == "tablespoons" {
                constant = 32.0978477549
            } else if to == "teaspoons" {
                constant = 96.2935432646
            } else if to == "fluidounces_us" {
                constant = 19.2740122069
            } else if to == "pints_us" {
                constant = 1.204625763
            } else if to == "cups_us" {
                constant = 2.375
            } else if to == "quarts_us" {
                constant = 0.6023122769
            } else if to == "tablespoons_us" {
                constant = 38.5478940677
            } else if to == "teaspoons_us" {
                constant = 115.6439950334
            } else if to == "millilitres" {
                constant = 570
            } else if to == "cups_au" {
                constant = 2.28
            } else if to == "tablespoons_au" {
                constant = 28.5
            } else if to == "teaspoons_au" {
                constant = 114
            }
        case "cups_au":
            if to == "fluidounces" {
                constant = 8.7987583193
            } else if to == "pints" {
                constant = 0.4399394644
            } else if to == "cups" {
                constant = 0.8798789287
            } else if to == "quarts" {
                constant = 0.2199692483
            } else if to == "tablespoons" {
                constant = 14.0780034013
            } else if to == "teaspoons" {
                constant = 42.2340102038
            } else if to == "fluidounces_us" {
                constant = 8.4535141259
            } else if to == "pints_us" {
                constant = 0.5283446329
            } else if to == "cups_us" {
                constant = 1.0416666667
            } else if to == "quarts_us" {
                constant = 0.2641720513
            } else if to == "tablespoons_us" {
                constant = 16.9069710824
            } else if to == "teaspoons_us" {
                constant = 50.7210504533
            } else if to == "pints_au" {
                constant = 0.4385964914
            } else if to == "millilitres" {
                constant = 250
            } else if to == "tablespoons_au" {
                constant = 12.5
            } else if to == "teaspoons_au" {
                constant = 50
            }
        case "tablespoons_au":
            if to == "fluidounces" {
                constant = 0.7039006656
            } else if to == "pints" {
                constant = 0.0351951572
            } else if to == "cups" {
                constant = 0.0703903143
            } else if to == "quarts" {
                constant = 0.0175975399
            } else if to == "tablespoons" {
                constant = 1.1262402721
            } else if to == "teaspoons" {
                constant = 3.3787208163
            } else if to == "fluidounces_us" {
                constant = 0.6762811301
            } else if to == "pints_us" {
                constant = 0.0422675707
            } else if to == "cups_us" {
                constant = 0.0833333334
            } else if to == "quarts_us" {
                constant = 0.0211337641
            } else if to == "tablespoons_us" {
                constant = 1.3525576866
            } else if to == "teaspoons_us" {
                constant = 4.0576840363
            } else if to == "pints_au" {
                constant = 0.0350877193
            } else if to == "cups_au" {
                constant = 0.08
            } else if to == "millilitres" {
                constant = 20
            } else if to == "teaspoons_au" {
                constant = 4
            }
        case "teaspoons_au":
            if to == "fluidounces" {
                constant = 0.1759751664
            } else if to == "pints" {
                constant = 0.0087987893
            } else if to == "cups" {
                constant = 0.0175975786
            } else if to == "quarts" {
                constant = 0.004399385
            } else if to == "tablespoons" {
                constant = 0.2815600681
            } else if to == "teaspoons" {
                constant = 0.8446802041
            } else if to == "fluidounces_us" {
                constant = 0.1690702826
            } else if to == "pints_us" {
                constant = 0.0105668927
            } else if to == "cups_us" {
                constant = 0.0208333334
            } else if to == "quarts_us" {
                constant = 0.0052834411
            } else if to == "tablespoons_us" {
                constant = 0.3381394217
            } else if to == "teaspoons_us" {
                constant = 1.0144210091
            } else if to == "pints_au" {
                constant = 0.0087719299
            } else if to == "cups_au" {
                constant = 0.02
            } else if to == "tablespoons_au" {
                constant = 0.25
            } else if to == "millilitres" {
                constant = 5
            }
        default:
            constant = 1.0
        }
        
        return String("\(constant * valueNum)")
    }
    
    func convertUnitToVolume(from: String, to: String, ingredientValue: Double, value: String) -> String {
        var gramValue = ""
        
        if(from == "grams") {
            gramValue = value
        } else {
            gramValue = self.convertWeight(from: from, to: "grams", value: value)
        }
        
        let volume = Double(gramValue)! / ingredientValue
        
        return convertVolume(from: "millilitres", to: to, value: String("\(volume)"))
    }
    
    func convertUnitToWeight(from: String, to: String, ingredientValue: Double, value: String) -> String {
        var mlValue = ""
        //var constant = 1.0
        
        if(from == "millilitres") {
            mlValue = value
        } else {
            mlValue = self.convertVolume(from: from, to: "millilitres", value: value)
        }
        
        let weight = Double(mlValue)! * ingredientValue
        
        return convertWeight(from: "grams", to: to, value: String("\(weight)"))
    }
    
    
    func formatValue(_ p: Double) -> String {
        valueFormatter.string(from: NSNumber(value: p)) ?? "-"
    }
    
    var valueFormatter: NumberFormatter = {
        let f = NumberFormatter()
        f.numberStyle = .decimal
        f.minimumFractionDigits = 0
        f.maximumFractionDigits = 2
        f.roundingMode = .halfUp
        
        return f
    }()
    
    
}

enum CalcError: Error {
    case error
}
