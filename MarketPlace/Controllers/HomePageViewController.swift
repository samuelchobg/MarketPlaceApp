//
//  HomePageViewController.swift
//  MarketPlace
//
//  Created by Samuel Cho on 20/8/2025.
//

import UIKit
import Firebase
import FirebaseAuth
import FirebaseFirestore


class HomePageViewController: UIViewController {
    


    
    func searchProducts(with query: String) {
        let db = Firestore.firestore()
        print("start fetching products with query \(query)")
        print(db)
        db.collection("products")
            .whereField("productName", isGreaterThanOrEqualTo: query)
            .whereField("productName", isLessThanOrEqualTo: query + "\u{f8ff}")
            .getDocuments { snapshot, error in
                print("snapshot,\(String(describing: snapshot))")
                if let error = error {
                    print("Error fetching products: \(error)")
                    return
                }

                guard let documents = snapshot?.documents else { return }

                self.filteredProducts = documents.compactMap { doc in
                    if let productName = doc.data()["productName"]{
                        print(productName)
                    }
                    do {
                        let product = try doc.data(as: Product.self)
                        print("Product fetched,\(product)")
                        return product
                    } catch {
                        print("Decoding error: \(error)")
                        return nil
                    }
                }

                DispatchQueue.main.async {
                    self.tableView.reloadData()
                }
            }
    }

    
    

    @IBOutlet weak var searchBar: UISearchBar!
    
    @IBOutlet weak var tableView: UITableView!
    var filteredProducts: [Product] = []
    var selectedProduct: Product?


    
    override func viewDidLoad() {
        super.viewDidLoad()
        searchBar.delegate = self
        tableView.dataSource = self
        tableView.delegate = self
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "productCell")

        // Do any additional setup after loading the view.
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "showProductDetail",
           let destinationVC = segue.destination as? ProductDetailViewController {
            destinationVC.product = selectedProduct
        }
    }




}
extension HomePageViewController: UITableViewDataSource{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return filteredProducts.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let product = filteredProducts[indexPath.row]
        let cell = tableView.dequeueReusableCell(withIdentifier: "productCell", for: indexPath)
        
        cell.textLabel?.text = product.productName
        cell.detailTextLabel?.text = "$\(product.price)"
        
        return cell
    }
    
    
}

extension HomePageViewController: UITableViewDelegate{
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        selectedProduct = filteredProducts[indexPath.row]
        performSegue(withIdentifier: "showProductDetail", sender: self)
    }

}
extension HomePageViewController: UISearchBarDelegate{
    func searchBarSearchButtonClicked(_ searchBar: UISearchBar) {
        print("Search pressed")
        guard let query = searchBar.text?.trimmingCharacters(in: .whitespacesAndNewlines), !query.isEmpty else {
            return
        }
        searchProducts(with: query)
        searchBar.resignFirstResponder() // dismiss keyboard
    }





}
