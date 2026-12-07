//
//  ScanDocuments.swift
//  CraftStore
//
//  Created by Garima Gupta on 6/10/24.
//  Copyright © 2024 Garima Gupta. All rights reserved.
//

import Foundation
import VisionKit

class ViewController: UIViewController, UIImagePickerControllerDelegate & UINavigationControllerDelegate {
    let imageView = UIImageView()
    let pickImageButton = UIButton(type: .system)
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupUI()
    }
    
    func setupUI() {
        view.backgroundColor = .white
        
        pickImageButton.setTitle("Pick Image", for: .normal)
        //pickImageButton.addTarget(self, action: #selector(pickImage), for: .touchUpInside)
        
        imageView.contentMode = .scaleAspectFit
        
        pickImageButton.translatesAutoresizingMaskIntoConstraints = false
        imageView.translatesAutoresizingMaskIntoConstraints = false
        
        view.addSubview(pickImageButton)
        view.addSubview(imageView)
        
        NSLayoutConstraint.activate([
            pickImageButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            pickImageButton.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            
            imageView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            imageView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            imageView.topAnchor.constraint(equalTo: view.topAnchor, constant: 50),
            imageView.bottomAnchor.constraint(equalTo: pickImageButton.topAnchor, constant: -20)
        ])
    }
    
}
