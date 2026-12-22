//
//  ViewController.swift
//  Level1
//
//  Created by Gorobets Oleg on 17.12.2026.
//

import UIKit

class ViewController: UIViewController {
    /// An array of posts
    private var posts: [Post] = []
    
    /// A counter for moving through an A counter for moving through an array of posts
    private var postPointer = 0

    @IBOutlet weak var postTitle: UILabel!
    
    @IBOutlet weak var postDescription: UITextView!
    
    @IBOutlet weak var postImage: UIImageView!
    
    @IBOutlet weak var previosPostButton: UIButton!
    
    @IBOutlet weak var nextPostButton: UIButton!
    
    @IBOutlet weak var editPostButton: UIButton!
    
    @IBOutlet weak var backPostButton: UINavigationItem!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUIObjects()
        setupPostContent()
        showPostContent()
    }

    /// Action to get the previos  post
    @IBAction func onPreviosButton(_ sender: Any) {
        if postPointer > 0 {
            postPointer -= 1
        } else {
            postPointer = posts.count - 1
        }
        showPostContent()
    }
    /// Action to get the next post
    @IBAction func onNextButton(_ sender: Any) {
        if postPointer < posts.count - 1 {
            postPointer += 1
        } else {
            postPointer = 0
        }
        showPostContent()
    }
    
    /// Action to edit the current post.
    /// Delegate Communication Pattern
    @IBAction func onEditButton(_ sender: Any) {
        backPostButton.backButtonTitle = postTitle.text
        let vc = storyboard?.instantiateViewController(identifier: "editVC") as! EditViewController
        vc.post = posts[postPointer]
        vc.delegate = self
        navigationController?.pushViewController(vc, animated: true)
    }
    
    /// Configuration of graphical objects
    func setupUIObjects() {
        previosPostButton.configuration?.background.cornerRadius = 8
        nextPostButton.configuration?.background.cornerRadius = 8
        editPostButton.configuration?.background.cornerRadius = 8
        postImage.layer.cornerRadius = 8
        postDescription.layer.borderWidth = 1
        postDescription.layer.borderColor = UIColor(named: "SecondColor")?.cgColor
        postDescription.layer.cornerRadius = 8
    }
    
    /// Show array elements in graphical objects
    func showPostContent() {
        postTitle.text = posts[postPointer].title
        postDescription.text = posts[postPointer].description
        postImage.image = UIImage(named: posts[postPointer].image)
    }
    
    /// Filling the array with data (posts)
    func setupPostContent() {
        posts = ContentStorage.content
    }
}

extension ViewController: UpdateDelegete {
    func updatePost(updatedPostTitle: String, updatedPostDescription: String) {
        self.posts[self.postPointer].title = updatedPostTitle
        self.posts[self.postPointer].description = updatedPostDescription
        self.showPostContent()
    }
}
