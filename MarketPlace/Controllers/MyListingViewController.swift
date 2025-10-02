//
//  MyListingViewController.swift
//  MarketPlace
//
//  Created by Samuel Cho on 23/9/2025.
//

import UIKit
import Firebase
import FirebaseAuth
import FirebaseFirestore

class MyListingViewController: UIViewController {

    @IBOutlet weak var tableView: UITableView!
    var myProducts:[Product] = []
    
    func loadMyProducts(){
        guard let userID = Auth.auth().currentUser?.uid else{return}
        print("Current user ID: \(userID)")
        let db = Firestore.firestore()
        db.collection("products").whereField("sellerID", isEqualTo: userID).getDocuments { snapshot, error in
            if let error = error{
                print("error fetching my listing,\(error)")
            }
            guard let documents = snapshot?.documents else{return}
            
            self.myProducts = documents.compactMap { doc in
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
//                DispatchQueue.main.async {
//                    self.tableView.reloadData()
//                }
            }
            DispatchQueue.main.async {
                print("Dispatch Queue was triggered")
                self.tableView.reloadData()
            }
        }
        
    }
    override func viewDidLoad() {
        super.viewDidLoad()
        tableView.dataSource = self
        tableView.delegate = self
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "MyProductCell")
        self.loadMyProducts()

        }
        
    }
    


extension MyListingViewController: UITableViewDataSource{
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return myProducts.count
    }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let product = myProducts[indexPath.row]
        let cell = tableView.dequeueReusableCell(withIdentifier: "MyProductCell", for: indexPath)
        
        cell.textLabel?.text = product.productName
        cell.detailTextLabel?.text = "$\(product.price)"
        
        return cell
    }
    
}

extension MyListingViewController: UITableViewDelegate{
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        
    }
}
