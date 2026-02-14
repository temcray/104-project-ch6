//
//  SpeciallistModel.swift
//  104-project-ch6
//
//  Created by Tatiana6mo on 2/12/26.
//

import Foundation

class Specialist: Identifiable {
    var id: UUID = UUID()
    var name: String
    var specialty: String
    var salaryRange: String
    var rating: Double
    var image: String

    init(name: String, specialty: String, salaryRange: String, rating: Double, image: String) {
        self.id = UUID()
        self.name = name
        self.specialty = specialty
        self.salaryRange = salaryRange
        self.rating = rating
        self.image = image
    }
}
