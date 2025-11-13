//
//  RestuarentModel.swift
//  Restaurent(Mock1)
//
//  Created by Purnasindhu-749 on 13/11/25.
//

import Foundation

enum CellModel {
    case collection(models: [RestuarentModel], rows: Int)
}

struct RestuarentModel : Codable {
    var name : String = ""
    var image : String = ""
    var rating : Float = 0.0
    var isFavorite : Bool = true
}
