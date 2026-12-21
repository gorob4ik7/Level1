//
//  EditViewController.swift
//  Level1
//
//  Created by Gorobets Oleg on 18.12.2026.
//

import UIKit

class EditViewController: UIViewController {
    /// Variable for current post on edit button press
    public var post: Post?
    
    ///  Use Closures / Callbacks
    public var completionHandler: ((Post)-> Void)?
    
    @IBOutlet weak var postImage: UIImageView!
    
    @IBOutlet weak var postTitle: UITextView!
    
    @IBOutlet weak var postDescription: UITextView!
    
    @IBOutlet weak var savePostButton: UIButton!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUIObjects()
        postTitle.text = post?.title
        postDescription.text = post?.description
        postImage.image = UIImage(named: post!.image)
    }
    
    /// Action to save the updated post.
    ///  Use Closures / Callbacks
    @IBAction func onSaveButton(_ sender: Any) {
        var updatedPost = post
        updatedPost?.title = postTitle.text
        updatedPost?.description = postDescription.text
        completionHandler!(updatedPost!)
        navigationController?.popViewController(animated: true)
    }
    
    /// Configuration of graphical objects
    func setupUIObjects() {
        savePostButton.configuration?.background.cornerRadius = 8
        
        postImage.layer.cornerRadius = 8
        
        postTitle.layer.borderWidth = 1
        postTitle.layer.borderColor = UIColor(named: "SecondColor")?.cgColor
        postTitle.layer.cornerRadius = 8
        
        postDescription.layer.borderWidth = 1
        postDescription.layer.borderColor = UIColor(named: "SecondColor")?.cgColor
        postDescription.layer.cornerRadius = 8
    }
}
