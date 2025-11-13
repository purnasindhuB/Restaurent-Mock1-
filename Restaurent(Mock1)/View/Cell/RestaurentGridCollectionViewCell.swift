//
//  RestaurentGridCollectionViewCell.swift
//  Restaurent(Mock1)
//
//  Created by Purnasindhu-749 on 13/11/25.
//

import UIKit
protocol FavButtonDelegate : AnyObject {
    func toggleFavIcon(for model : RestuarentModel, isFavorite : Bool)
}

class RestaurentGridCollectionViewCell: UICollectionViewCell {
 static var identifier = "restaurentGridCollectionViewCell"
    weak var delegate :FavButtonDelegate?
    var model = RestuarentModel()
    
    private var restaurentNameLabel : UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = .systemFont(ofSize: 16,weight: .medium)
        label.textColor = .black
        return label
    }()
    
    private var restaurentRatingLabel : UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 10)
        label.textColor = .darkGray
        return label
    }()
    
    private var restaurentImage : UIImageView = {
        let image = UIImageView()
        return image
    }()
    
    private var favoriteIcon : UIImageView = {
        let image = UIImageView()
        image.tintColor = .systemPink
        return image
    }()
    
    override func layoutSubviews() {
        super.layoutSubviews()
        
        restaurentImage.frame = CGRect(x: 5, y: 5, width: contentView.frame.width - 10, height: contentView.frame.height - 80)
        restaurentNameLabel.frame = CGRect(x: 5, y: contentView.frame.height - 50, width: contentView.frame.width - 60, height: 20)
        restaurentRatingLabel.frame = CGRect(x: 5, y: restaurentNameLabel.frame.maxY + 2, width: 50, height: 15)
        favoriteIcon.frame = CGRect(x: contentView.frame.width - 30, y: 10, width: 20, height: 20)

        restaurentImage.clipsToBounds = true
        restaurentImage.layer.cornerRadius = 15
        
        contentView.addSubview(restaurentImage)
        contentView.addSubview(restaurentNameLabel)
        contentView.addSubview(restaurentRatingLabel)
        contentView.addSubview(favoriteIcon)
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(didTapFavIcon))
        favoriteIcon.isUserInteractionEnabled = true
        favoriteIcon.addGestureRecognizer(tapGesture)
    }
    
    func configureCell(with model : RestuarentModel) {
        self.model = model
        restaurentNameLabel.text = model.name
        restaurentImage.image = UIImage(named: model.image) ?? UIImage(named:"image")
        restaurentRatingLabel.text = "\(model.rating)"
        favoriteIcon.image = model.isFavorite ? UIImage(systemName: "heart.fill") : UIImage(systemName: "heart")
    }
    
    @objc func didTapFavIcon() {
        self.model.isFavorite.toggle()
        delegate?.toggleFavIcon(for: model, isFavorite: model.isFavorite)
    }
    
}
