//
//  Parser.swift
//  Runner
//
//  Created by Juri Elonen on 11.1.2026.
//
import Foundation

protocol JSONParsable: Codable {}

extension JSONParsable {
    /// Parse object from a dictionary [String: Any]
    static func from(dictionary: [String: Any]) throws -> Self {
        let data = try JSONSerialization.data(
            withJSONObject: dictionary,
            options: []
        )
        let decoder = JSONDecoder()
        return try decoder.decode(Self.self, from: data)
    }

    /// Parse a single object from JSON Data
    static func from(jsonData: Data) throws -> Self {
        let decoder = JSONDecoder()
        return try decoder.decode(Self.self, from: jsonData)
    }

    /// Parse a single object from JSON String
    static func from(jsonString: String) throws -> Self {
        guard let data = jsonString.data(using: .utf8) else {
            throw JSONParsingError.invalidString
        }
        return try from(jsonData: data)
    }

    /// Parse an array from JSON Data
    static func arrayFrom(jsonData: Data) throws -> [Self] {
        let decoder = JSONDecoder()
        return try decoder.decode([Self].self, from: jsonData)
    }

    /// Parse an array from JSON String
    static func arrayFrom(jsonString: String) throws -> [Self] {
        guard let data = jsonString.data(using: .utf8) else {
            throw JSONParsingError.invalidString
        }
        return try arrayFrom(jsonData: data)
    }

    // MARK: - Encoding (Serialization)

    /// Convert object to JSON Data
    func toJSONData(prettyPrinted: Bool = true) throws -> Data {
        let encoder = JSONEncoder()
        if prettyPrinted {
            encoder.outputFormatting = .prettyPrinted
        }
        return try encoder.encode(self)
    }

    /// Convert object to JSON String
    func toJSONString(prettyPrinted: Bool = true) throws -> String {
        let data = try toJSONData(prettyPrinted: prettyPrinted)
        guard let string = String(data: data, encoding: .utf8) else {
            throw JSONParsingError.invalidEncoding
        }
        return string
    }

    // MARK: - Advanced Parsing with Custom Configuration

    /// Parse with custom decoder configuration
    static func from(
        jsonData: Data,
        dateDecodingStrategy: JSONDecoder.DateDecodingStrategy =
            .deferredToDate,
        keyDecodingStrategy: JSONDecoder.KeyDecodingStrategy = .useDefaultKeys
    ) throws -> Self {
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = dateDecodingStrategy
        decoder.keyDecodingStrategy = keyDecodingStrategy
        return try decoder.decode(Self.self, from: jsonData)
    }

    /// Encode with custom encoder configuration
    func toJSONData(
        prettyPrinted: Bool = true,
        dateEncodingStrategy: JSONEncoder.DateEncodingStrategy =
            .deferredToDate,
        keyEncodingStrategy: JSONEncoder.KeyEncodingStrategy = .useDefaultKeys
    ) throws -> Data {
        let encoder = JSONEncoder()
        if prettyPrinted {
            encoder.outputFormatting = .prettyPrinted
        }
        encoder.dateEncodingStrategy = dateEncodingStrategy
        encoder.keyEncodingStrategy = keyEncodingStrategy
        return try encoder.encode(self)
    }
}

enum JSONParsingError: Error {
    case invalidString
    case invalidEncoding
}
