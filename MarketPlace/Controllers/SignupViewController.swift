//
//  signupViewController.swift
//  MarketPlace
//
//  Created by Samuel Cho on 20/8/2025.
//

import UIKit
import FirebaseCore
import FirebaseAuth

class SignupViewController: UIViewController {


    @IBOutlet weak var signupEmailTextField: UITextField!
    
    @IBOutlet weak var signupPasswordTextField: UITextField!
    
    
    @IBAction func signupButtonPressed(_ sender: Any) {
        
        if let email = signupEmailTextField.text,let password = signupPasswordTextField.text{
            Auth.auth().createUser(withEmail: email, password: password) { authResult, error in
                if let error = error as NSError? {
                    print(error)
                    self.handleSignupError(error)
                } else {
                    //Navigate to the chat view controller
                    self.performSegue(withIdentifier: "signupToHomePage", sender: self)
                }
            }
        }

        
    }
    
    func handleSignupError(_ error: NSError) {
        var message = "Something went wrong. Please try again."

        if let errorCode = AuthErrorCode(rawValue: error.code) {
            switch errorCode {
            case .emailAlreadyInUse:
                message = "This email is already registered. Try logging in instead."
            case .invalidEmail:
                message = "Please enter a valid email address."
            case .weakPassword:
                message = "Your password is too weak. It must be at least 6 characters."
            case .networkError:
                message = "Network error. Check your connection and try again."
            default:
                message = error.localizedDescription
            }
        }

        showSignupError(message: message)
    }

    func showSignupError(message: String) {
        let alert = UIAlertController(title: "Signup Error", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        self.present(alert, animated: true)
    }

}
