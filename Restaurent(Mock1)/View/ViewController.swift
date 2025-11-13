//
//  ViewController.swift
//  Restaurent(Mock1)
//
//  Created by Purnasindhu-749 on 13/11/25.
//

import UIKit

class ViewController: UIViewController {
    func didTapRestuarent(with model: RestuarentModel) {
        print("Cell \(model)")
    }
    
    private var models = [CellModel]()
    private var restaurents = [RestuarentModel]()
    private var filterRestaurents : [RestuarentModel] = []
    
    private var tableView : UITableView = {
        let table = UITableView()
        table.register(UITableViewCell.self, forCellReuseIdentifier: "cell")
        table.register(TableViewCollectionViewCell.self, forCellReuseIdentifier: TableViewCollectionViewCell.identifier)
        
        return table
    }()
    
    func setupModels() {
        restaurents.append(contentsOf: [RestuarentModel(name: "Riyaz", image: "Image 6", rating: 4.7, isFavorite: true),
                                           RestuarentModel(name: "Reshma", image: "Image 1", rating: 4.7, isFavorite: true),
                                           RestuarentModel(name: "Dominos", image: "Image", rating: 4.7, isFavorite: true),
                                           RestuarentModel(name: "KFC", image: "Image 2", rating: 4.7, isFavorite: true),
                                           RestuarentModel(name: "PizzaHut", image: "Image 3", rating: 4.7, isFavorite: true),
                                           RestuarentModel(name: "Gareeb", image: "Image 4", rating: 4.7, isFavorite: true),
                                           RestuarentModel(name: "Salma", image: "Image 5", rating: 4.7, isFavorite: true),
                                          ])
        models.append(.collection(models: restaurents, rows: 2))
        filterRestaurents = restaurents
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        tableView.dataSource = self
        tableView.delegate = self
        setupModels()
        view.addSubview(tableView)
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        self.navigationItem.title = "Restaurents"
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        tableView.frame = view.bounds
        tableView.tableHeaderView = searchView()
    }
    
    private func searchView() -> UIView? {
        lazy   var searchBar:UISearchBar = UISearchBar(frame: CGRectMake(0, 0, 200, 100))
        searchBar.delegate = self
        return searchBar
    }
}

extension ViewController : UITableViewDelegate {
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        switch models[indexPath.section] {
        case .collection(_,let rows) : return 180 * CGFloat(rows)
        }
    }


func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
    print("Item tapped\(models[indexPath.row])")
}
}

extension ViewController : UITableViewDataSource {
    func numberOfSections(in tableView: UITableView) -> Int {
        return models.count
    }
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        switch models[section] {
        case .collection( _, _) : return 1
        }
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        switch models[indexPath.section]{
        case .collection(models: _,_) :
            let cell = tableView.dequeueReusableCell(withIdentifier:TableViewCollectionViewCell.identifier , for: indexPath) as! TableViewCollectionViewCell
            cell.configureCell(with: filterRestaurents)
            return cell
        }
    }
}

extension ViewController : UISearchBarDelegate {
    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
        filterRestaurents = []
            if searchText.isEmpty {
                filterRestaurents = restaurents
            } else {
                filterRestaurents = restaurents.filter { $0.name.uppercased().contains(searchText.uppercased()) }
            }
        self.tableView.reloadData()
    }
}
