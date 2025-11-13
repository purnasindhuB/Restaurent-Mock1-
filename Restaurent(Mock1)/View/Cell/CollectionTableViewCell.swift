//
//  RestaurentCollectionViewCell.swift
//  Restaurent(Mock1)
//
//  Created by Purnasindhu-749 on 13/11/25.
//

import UIKit


class TableViewCollectionViewCell: UITableViewCell {
    
    static var  identifier = "tableViewCollectionViewCell"
    private var restuarents : [RestuarentModel] = []
    
    private var collectionView: UICollectionView

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .vertical
        layout.itemSize = CGSize(width: 180, height: 180)
        layout.sectionInset = UIEdgeInsets(top: 3, left: 3, bottom: 3, right: 3)

        collectionView = UICollectionView(frame: .zero, collectionViewLayout: layout)
        super.init(style: style, reuseIdentifier: reuseIdentifier)

        collectionView.showsVerticalScrollIndicator = false
        collectionView.showsHorizontalScrollIndicator = false
        collectionView.delegate = self
        collectionView.dataSource = self
        collectionView.register(RestaurentGridCollectionViewCell.self, forCellWithReuseIdentifier: RestaurentGridCollectionViewCell.identifier)
        contentView.addSubview(collectionView)
    }
    
   
    
    override func layoutSubviews() {
        super.layoutSubviews()
        collectionView.frame = contentView.bounds
    }
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func configureCell(with models : [RestuarentModel]) {
        self.restuarents = models
        collectionView.reloadData()
    }
}

extension TableViewCollectionViewCell : UICollectionViewDelegate,UICollectionViewDataSource{
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
       return restuarents.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let restaurent = restuarents[indexPath.row]
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: RestaurentGridCollectionViewCell.identifier, for: indexPath) as! RestaurentGridCollectionViewCell
        cell.configureCell(with: restaurent)
        cell.delegate = self
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didDeselectItemAt indexPath: IndexPath) {
        collectionView.deselectItem(at: indexPath, animated: true)
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
//        delegate?.didTapRestuarent(with: restuarents[indexPath.row])
        print("Item got selected \(restuarents[indexPath.row])")
    }
    
}

extension TableViewCollectionViewCell: FavButtonDelegate {
    func toggleFavIcon(for model: RestuarentModel, isFavorite: Bool) {
            
            if let index = restuarents.firstIndex(where:  {$0.name == model.name}){
                restuarents[index].isFavorite = model.isFavorite
            }
            collectionView.reloadData()
        }
    }


    

    

