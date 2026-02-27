//
//  ContentView.swift
//  KisilerUygulamasi
//
//  Created by Talha Pakdil on 10.02.2026.
//

import SwiftUI

struct Anasayfa: View {
    

  @State private var aramaKelimesi = ""
    
  @ObservedObject var viewmodel = AnasayfaViewModel()
    
    init(){
        
        let appearance = UINavigationBarAppearance()

        UINavigationBar.appearance().standardAppearance = appearance
        UINavigationBar.appearance().scrollEdgeAppearance = appearance
        UINavigationBar.appearance().compactAppearance = appearance
        
    }
    
    
    
    
    var body: some View {
        
        NavigationStack{
            
            List{
                ForEach(viewmodel.kisilerListesi){ kisi in
                    NavigationLink(destination: KisiDetaySayfa(kisiler: kisi)) //icine herhangı bır widget koyulabılır
                    {
                       KisillerSatir(kisi: kisi)
                    }
                    
                }.onDelete(perform: sil)
                
            }
            .onAppear {
                veritabaniKopyala()
                viewmodel.kullaniciYukle()
            }
            .navigationTitle("Kişiler").navigationBarTitleDisplayMode( .large)
                .toolbar{
                    ToolbarItem(placement: .topBarTrailing){
                        NavigationLink( destination: KisiKayitSayfa()){
                            Image(systemName: "plus")
                        }
                    }
                    
                }
                
                
        }
        .searchable(text: $aramaKelimesi,prompt: "ara").onChange(of: aramaKelimesi){
            _ ,sonuc in
                    viewmodel.ara(aramakelime: sonuc)
        }
        
    }
    
    
    
    func sil(at offset:IndexSet){
        
        let kisi = viewmodel.kisilerListesi[offset.first!]
        
        viewmodel.sil(kisiId: kisi.kisi_id!)
    }
    func veritabaniKopyala(){
        
        let bundle = Bundle.main.path(forResource: "rehber", ofType: ".sqlite")
        let veritabaniYolu = NSSearchPathForDirectoriesInDomains(.documentDirectory, .userDomainMask, true).first!
        let hedefYol = URL(fileURLWithPath: veritabaniYolu).appendingPathComponent("rehber.sqlite")
        let fm = FileManager.default
        if fm.fileExists(atPath: hedefYol.path) {
        print("Veritabanı daha önce kopyalanmış.")
        }else{
        do{
        try fm.copyItem(atPath: bundle!, toPath: hedefYol.path)
        }catch{
        print(error.localizedDescription)
        }
        }
    }
}

#Preview {
    Anasayfa()
}
