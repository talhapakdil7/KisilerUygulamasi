//
//  KisillerSatir.swift
//  KisilerUygulamasi
//
//  Created by Talha Pakdil on 15.02.2026.
//

import SwiftUI

struct KisillerSatir: View {
    var kisi = Kisiler()
    var body: some View {
        VStack(alignment: .leading, spacing: 16){
            
            Text(kisi.kisi_ad!).font(.system(size: 25))
            Text(kisi.kisi_tel!).font(.system(size: 25)).foregroundStyle(.gray)
            
        }
    }
}

#Preview {
    KisillerSatir()
}
