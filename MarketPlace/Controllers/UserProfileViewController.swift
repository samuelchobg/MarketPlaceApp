//
//  UserProfileViewController.swift
//  MarketPlace
//
//  Created by Samuel Cho on 25/8/2025.
//
import UIKit
import FirebaseAuth
import FirebaseCore
import FirebaseFirestore

class UserProfileViewController: UIViewController{
    
    @IBAction func logoutButton(_ sender: Any) {
        
        do {
            try Auth.auth().signOut()
            resetToInitialViewController()
        } catch let signOutError as NSError {
          print("Error signing out: %@", signOutError)
        }
    }
    override func viewDidLoad() {
        
    }
    func resetToInitialViewController() {
        guard let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
              let window = windowScene.windows.first else {
            return
        }

        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        let initialVC = storyboard.instantiateInitialViewController()
        window.rootViewController = initialVC
        window.makeKeyAndVisible()
    }


}
