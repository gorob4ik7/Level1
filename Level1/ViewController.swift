//
//  ViewController.swift
//  Level1
//
//  Created by Gorobets Oleg on 17.12.2026.
//

import UIKit

class ViewController: UIViewController {
    //array
    var posts: [Post] = []
    var postPointer = 0

    
    @IBOutlet weak var postTitle: UILabel!
    
    @IBOutlet weak var postDescription: UITextView!
    
    @IBOutlet weak var postImage: UIImageView!
    
    @IBOutlet weak var previosPostButton: UIButton!
    
    @IBOutlet weak var nextPostButton: UIButton!
    
    @IBOutlet weak var editPostButton: UIButton!
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUIObjects()
        setupPostContent()
        showPostContent()
    }

    @IBAction func onPreviosButton(_ sender: Any) {
        if postPointer > 0 {
            postPointer -= 1
        } else {
            postPointer = posts.count - 1
        }
        showPostContent()
    }
    
    @IBAction func onNextButton(_ sender: Any) {
        if postPointer < posts.count - 1 {
            postPointer += 1
        } else {
            postPointer = 0
        }
        showPostContent()
    }
    
    @IBAction func onEditButton(_ sender: Any) {
    }
    
    func setupUIObjects() {
        previosPostButton.configuration?.background.cornerRadius = 8
        nextPostButton.configuration?.background.cornerRadius = 8
        editPostButton.configuration?.background.cornerRadius = 8
        
        postImage.layer.cornerRadius = 8
        
        postDescription.layer.borderWidth = 1
        postDescription.layer.borderColor = UIColor(named: "SecondColor")?.cgColor
        postDescription.layer.cornerRadius = 8
    }
    
    func showPostContent() {
        postTitle.text = posts[postPointer].postTitle
        postDescription.text = posts[postPointer].postDescription
        postImage.image = UIImage(named: posts[postPointer].postImage)
    }
    
    func setupPostContent() {
        posts = ContentStorage.content
    }
}

