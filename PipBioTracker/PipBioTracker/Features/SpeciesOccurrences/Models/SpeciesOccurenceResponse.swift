//
//  SpeciesOccurenceResponse.swift
//  PipBioTracker
//
//  Created by Joao.Silva.1m on 2026-03-07.
//

import Foundation

struct SpeciesOccurencesResponse: Decodable {
    let offset: Int
    let limit: Int
    let endOfRecords: Bool
    let count: Int
    let results: [SpeciesOccurence]
}
