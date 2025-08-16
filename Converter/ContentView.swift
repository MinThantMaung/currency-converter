//
//  ContentView.swift
//  Converter
//
//  Created by Min Thant on 15/08/2025.
//

import SwiftUI

import SwiftUI

enum CurrencySelectionType {
    case from
    case to
}

struct ContentView: View {
    @State private var showCurrency = false
    @State private var selectionType: CurrencySelectionType? = nil
    @State private var selectedCurrencyFrom: Currency? = nil
    @State private var selectedCurrencyTo: Currency? = nil
    @State private var amount: String = ""

    let currencies: [Currency] = [
        Currency(initialCode: "US", code: "USD", name: "United States Dollar", currencySign: "$"),
        Currency(initialCode: "EU", code: "EUR", name: "Euro", currencySign: "€"),
        Currency(initialCode: "JP", code: "JPY", name: "Japanese Yen", currencySign: "¥"),
        Currency(initialCode: "GB", code: "GBP", name: "British Pound", currencySign: "£"),
        Currency(initialCode: "AU", code: "AUD", name: "Australian Dollar", currencySign: "$"),
        Currency(initialCode: "CA", code: "CAD", name: "Canadian Dollar", currencySign: "$"),
        Currency(initialCode: "CH", code: "CHF", name: "Swiss Franc", currencySign: "CHF"),
        Currency(initialCode: "CN", code: "CNY", name: "Chinese Yuan", currencySign: "¥"),
        Currency(initialCode: "KR", code: "KRW", name: "South Korean Won", currencySign: "₩"),
        Currency(initialCode: "IN", code: "INR", name: "Indian Rupee", currencySign: "₹")
    ]

    var body: some View {
        NavigationStack{
            VStack(spacing: 24){
                Image(systemName: "globe")
                    .imageScale(.large)
                    .foregroundStyle(.tint)
                Text("Convert Currency in real-time")
                
                Spacer().frame(height: 32)

                VStack(alignment: .leading){
                    Text("From")
                        .font(.subheadline)
                        .foregroundColor(.secondary)

                    HStack {
                        Button {
                            selectionType = .from
                            showCurrency = true
                        } label: {
                            HStack(spacing: 4) {
                                if let from = selectedCurrencyFrom {
                                    Text(from.initialCode)
                                        .font(.title2)
                                        .fontWeight(.semibold)
                                        .frame(width: 40, alignment: .leading)
                                        .foregroundColor(.primary)
                                    Text(from.code)
                                        .foregroundColor(.primary)
                                } else {
                                    Image(systemName: "globe")
                                        .foregroundColor(.secondary)
                                    Text("Select")
                                        .foregroundColor(.primary)
                                }

                                Image(systemName: "chevron.down")
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                            }
                        }

                        Divider()
                            .frame(height: 20)
                            .padding(.horizontal, 4)

                        TextField("Enter amount", text: $amount)
                            .keyboardType(.decimalPad)
                    }
                }
                Button{
                    
                }label: {
                    Image(systemName: "globe")
                        .foregroundColor(.secondary)
                }
                VStack(alignment: .leading){
                    Text("To")
                        .font(.subheadline)

                    HStack {
                        Button {
                            selectionType = .to
                            showCurrency = true
                        } label: {
                            HStack(spacing: 4) {
                                if let from = selectedCurrencyTo {
                                    Text(from.initialCode)
                                        .font(.title2)
                                        .fontWeight(.semibold)
                                        .frame(width: 40, alignment: .leading)
                                        .foregroundColor(.primary)
                                    Text(from.code)
                                        .foregroundColor(.primary)
                                } else {
                                    Image(systemName: "globe")
                                        .foregroundColor(.secondary)
                                    Text("Select")
                                        .foregroundColor(.primary)
                                }

                                Image(systemName: "chevron.down")
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                            }
                        }

                        Divider()
                            .frame(height: 20)
                            .padding(.horizontal, 4)

                        TextField("Enter amount", text: $amount)
                            .keyboardType(.decimalPad)
                    }
                }
            }
            .padding()
            .navigationTitle("Currency Converter")
            .sheet(isPresented: $showCurrency){
                
            } content:{
                CurrencyPickerView(currency: currencies) { item in
                    if selectionType == .from {
                           selectedCurrencyFrom = item
                       } else if selectionType == .to {
                           selectedCurrencyTo = item
                       }
                    showCurrency = false
                }
            }
        }
    }
}


#Preview {
    ContentView()
}
