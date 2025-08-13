//
//  CodableBundleExtension.swift
//  Touchdown
//
//  Created by Erick Nungaray on 12/08/25.
//

import Foundation

extension Bundle {
    /// Decodifica un archivo JSON del bundle a `T`.
    func decode<T: Decodable>(
        _ filename: String,
        dateDecodingStrategy: JSONDecoder.DateDecodingStrategy = .deferredToDate,
        keyDecodingStrategy: JSONDecoder.KeyDecodingStrategy = .useDefaultKeys
    ) -> T {
        guard let url = self.url(forResource: filename, withExtension: nil) else {
            fatalError("No se encontró \(filename) en el bundle.")
        }

        guard let data = try? Data(contentsOf: url) else {
            fatalError("No se pudo cargar \(filename) desde el bundle.")
        }

        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = dateDecodingStrategy
        decoder.keyDecodingStrategy = keyDecodingStrategy

        do {
            return try decoder.decode(T.self, from: data)
        } catch {
            fatalError("No se pudo decodificar \(filename): \(error)")
        }
    }
}
