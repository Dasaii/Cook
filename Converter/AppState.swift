//
//  AppState.swift
//  Converter
//
//  Created by David Stribling on 30/04/2020.
//  Copyright © 2020 David Stribling. All rights reserved.
//

import SwiftUI
import Combine

class AppState: ObservableObject {
    
    @State var activeIndex1 = 0
    @State var input1 = 0.0
    @State var inputText1: String = "0"
    
    @State var units1 = unitData
    
}
