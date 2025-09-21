//
//  Bundle-Decodable.swift
//  MoonShot
//
//  Created by Peyman on 9/18/25.
//

import Foundation

extension Bundle{
    // insted of [String: Astronaut] we use T
    func decode<T: Codable>(_ file: String) -> T {
        guard let url = self.url(forResource: file, withExtension: nil) else {
            fatalError("Failed to locate \(file) in bundle.")
        }
        
        guard let data = try? Data(contentsOf: url) else{
            fatalError("Failed to load \(file) from bundle.")
        }
        
        let decoder = JSONDecoder()
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        decoder.dateDecodingStrategy = .formatted(formatter)
        
        do{
            return try decoder.decode(T.self, from: data)
        }catch DecodingError.keyNotFound(let key, let context) {
            fatalError("Failed to decode \(file) from bundel due to missing key '\(key.stringValue)' _ \(context.debugDescription).")
        }catch DecodingError.typeMismatch(_,let context){
            fatalError("Failed to decode \(file) from bundel due to type mismatch _ \(context.debugDescription).")
        }catch DecodingError.valueNotFound(let type, let context){
            fatalError("Failed to decode \(file) from bundel due to missing \(type) _ value \(context.debugDescription).")
        }catch DecodingError.dataCorrupted(_){
            fatalError("Failed to decode \(file) from bundel because it appears to be invalid JSON")
        }catch{
            fatalError("Failed to decode \(file) from bundel \(error.localizedDescription)")
        }
    }
}
