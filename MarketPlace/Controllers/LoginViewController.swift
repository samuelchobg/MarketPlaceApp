//
//  LoginViewController.swift
//  MarketPlace
//
//  Created by Samuel Cho on 20/8/2025.
//

import UIKit
import FirebaseAuth


class LoginViewController: UIViewController {

    @IBOutlet weak var emailTextfield: UITextField!
    
    @IBOutlet weak var passwordTextfield: UITextField!
    @IBAction func loginButton(_ sender: Any) {
        
        if let email = emailTextfield.text,let password = passwordTextfield.text{
            Auth.auth().signIn(withEmail: email, password: password) { authResult, error in
                if let error = error as NSError?{
                    print(error)
                    self.handleLoginError(error)
                } else {
                    
                    self.performSegue(withIdentifier: "loginToHomePage" , sender: self)



                    
                }
            }
        }
    }
    
    func handleLoginError(_ error: NSError) {
        var message = "Login failed. Please try again."

        if let errorCode = AuthErrorCode(rawValue: error.code) {
            switch errorCode {
            case .userNotFound:
                message = "No account found with this email. Please sign up first."
            case .wrongPassword:
                message = "Incorrect password. Please try again."
            case .invalidEmail:
                message = "Please enter a valid email address."
            case .userDisabled:
                message = "This account has been disabled. Contact support for help."
            case .networkError:
                message = "Network error. Check your connection and try again."
            default:
                message = error.localizedDescription
            }
        }

        showLoginError(message: message)
    }
    
    func showLoginError(message: String) {
        let alert = UIAlertController(title: "Login Error", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        self.present(alert, animated: true)
    }

}
