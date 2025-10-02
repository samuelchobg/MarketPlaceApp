//
//  CreateViewController.swift
//  MarketPlace
//
//  Created by Samuel Cho on 25/8/2025.
//
import UIKit
import Firebase
import FirebaseAuth
import FirebaseFirestore



class CreateViewController: UIViewController,UIPickerViewDelegate,UIPickerViewDataSource{
    
    let conditionOptions = ["New","Second-hand"]
    let conditionPicker = UIPickerView()
    override func viewDidLoad() {
        super.viewDidLoad()
        conditionPicker.delegate = self
        conditionPicker.dataSource = self
        conditionTextField.inputView = conditionPicker
    }
    
    func showAlert(message: String) {
        let alert = UIAlertController(title: "Missing Information", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }

    func saveProductToFirebase(productName: String,
                               productDetail: String,
                               price: Double,
                               productCondition: ProductCondition) {
        
        guard let userID = Auth.auth().currentUser?.uid else {
            print("User not logged in.")
            return
        }
        
        let product = Product(
            productName: productName,
            productDetail: productDetail,
            price: price,
            productCondition: productCondition,
            sellerID: userID,
            timestamp: Date()
        )
        
        let db = Firestore.firestore()
        db.collection("products").addDocument(data: product.dictionary) { error in
            if let error = error {
                print("Error saving product: \(error.localizedDescription)")
            } else {
                print("Product saved successfully!")
            }
        }
    }


    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        return 1
    }
    
    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        return conditionOptions.count
    }
    
    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
        return conditionOptions[row]
    }
    
    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
        conditionTextField.text = conditionOptions[row]
        conditionTextField.resignFirstResponder()
    }
    
    
    @IBOutlet weak var productNameTextField: UITextField!
    
    @IBOutlet weak var productDetailTextField: UITextField!
    
    @IBOutlet weak var priceTextField: UITextField!
    
    @IBOutlet weak var conditionTextField: UITextField!
    
    
    

    @IBAction func createItem(_ sender: Any) {
        // Assuming these are your text fields
        let productName = productNameTextField.text?.trimmingCharacters(in: .whitespacesAndNewlines)
        let productDetail = productDetailTextField.text?.trimmingCharacters(in: .whitespacesAndNewlines)
        let priceText = priceTextField.text?.trimmingCharacters(in: .whitespacesAndNewlines)
        let conditionText = conditionTextField.text?.trimmingCharacters(in: .whitespacesAndNewlines)


        

        // Create a dictionary of field names and their values
        let fields: [String: String?] = [
            "Product Name": productName,
            "Product Detail": productDetail,
            "Price": priceText,
            "Product Condition": conditionText
        ]

        // Find which fields are empty
        let emptyFields = fields.filter { $0.value?.isEmpty ?? true }.map { $0.key }

        if emptyFields.isEmpty {
            
            if let safePriceText = priceText,let safePriceDouble = Double(safePriceText),let safeConditionText = conditionText?.lowercased(), let safeProductCondition = ProductCondition(rawValue: safeConditionText){
                saveProductToFirebase(productName: productName! , productDetail: productDetail!, price: safePriceDouble, productCondition: safeProductCondition)
                productNameTextField.text = ""
                productDetailTextField.text = ""
                priceTextField.text = ""
                conditionTextField.text = ""
                
            }else{
                return
            }

        } else {
            // Show alert with missing fields
            let missing = emptyFields.joined(separator: ", ")
            showAlert(message: "Please fill in the following fields: \(missing)")
        }

        
    }
}

