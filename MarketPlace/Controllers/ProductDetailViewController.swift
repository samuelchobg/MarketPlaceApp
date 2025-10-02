//
//  ProductDetailViewController.swift
//  MarketPlace
//
//  Created by Samuel Cho on 25/8/2025.
//
import UIKit

class ProductDetailViewController: UIViewController{
    var product: Product?
    
    @IBOutlet weak var productNameLabel: UILabel!
    
    @IBOutlet weak var productDetailTextView: UITextView!
    
    @IBOutlet weak var priceLabel: UILabel!
    
    @IBOutlet weak var productConditionLabel: UILabel!
    
    @IBOutlet weak var sellerIDLabel: UILabel!
    
    override func viewDidLoad() {
        guard let product = product else {return}
        
        productNameLabel.text = "Product name: \(product.productName)"
        productDetailTextView.text = "Product Detail \n,\(product.productDetail)"
        priceLabel.text = "Price: \(product.price)"
        productConditionLabel.text = "Product Condition: \(product.productCondition.rawValue)"
        sellerIDLabel.text = "Seller ID: \(product.sellerID)"
        
    }
    
    
}
