//
//  Currency.swift
//  Converter
//
//  Created by Min Thant on 15/08/2025.
//
import Foundation

struct Currency: Identifiable, Hashable {
    let id = UUID()
    let initialCode: String
    let code: String
    let name: String
    let currencySign: String
}

