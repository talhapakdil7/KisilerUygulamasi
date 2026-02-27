//
//  KisiKayitSayfa.swift
//  KisilerUygulamasi
//
//  Created by Talha Pakdil on 10.02.2026.
//

import SwiftUI

struct KisiKayitSayfa: View {
    @State private var kisiAd = ""
    @State private var kisiTel = ""
    var viewModel  = KisiKayitViewModel()
   
    var body: some View {
        
        VStack(spacing: 100){
            
            TextField("kisi ad", text: $kisiAd).textFieldStyle(RoundedBorderTextFieldStyle()).padding(10)
            
            TextField("kisi tel", text: $kisiTel).textFieldStyle(RoundedBorderTextFieldStyle()).padding(10)
            
            Button("kayıt"){
                viewModel.Kaydet(kisiAd, kisiTel)
                
            
            }
            
            
        }.navigationTitle("Kişi Kayıt")
         
    }
}

#Preview {
    KisiKayitSayfa()
}
