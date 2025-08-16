//
//  CurrencyPicker.swift
//  Converter
//
//  Created by Min Thant on 15/08/2025.
//

import SwiftUI

struct CurrencyPickerView: View {
    let currency: [Currency]
    let onCurrencySelected: (Currency) -> Void
   
    var body: some View {
        NavigationView {
            List(currency, id: \.self) { item in
                Button {
                    onCurrencySelected(item)
                } label: {
                    HStack(spacing: 16) {
                        Text(item.initialCode)
                            .font(.title2)
                            .fontWeight(.semibold)
                            .frame(width: 40, alignment: .leading)
                        
                        VStack(alignment: .leading, spacing: 4) {
                            Text(item.name)
                                .font(.body)
                                .foregroundColor(.primary)
                            
                            HStack(spacing: 4) {
                                Text(item.code)
                                    .font(.subheadline)
                                    .foregroundColor(.secondary)
                                Text(item.currencySign)
                                    .font(.subheadline)
                                    .foregroundColor(.secondary)
                            }
                        }
                    }
                    .padding(.vertical, 4)
                }
                .buttonStyle(PlainButtonStyle())
            }
            .navigationTitle("Select Source Country")
        }
    }
}


