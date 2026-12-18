//
//  PostStorage.swift
//  Level1
//
//  Created by Gorobets Oleg on 18.12.2026.
//
import UIKit

enum ContentStorage {
    static let content: [Post] = [
        Post(
            postTitle: "The sun tree post",
            postDescription: "Beautiful tree in the middle of a field covered with grass with the tree line in the background",
            postImage: "1"
        ),
        Post(
            postTitle: "Anime Naruto",
            postDescription: "Uchiha Sasuke",
            postImage: "2"
        ),
        Post(
            postTitle: "Anime Slime",
            postDescription: "Rimuru Tempest",
            postImage: "3"
        ),
        Post(
            postTitle: "Business",
            postDescription: "Discord channel",
            postImage: "4"
        ),
        Post(
            postTitle: "Star Wars",
            postDescription: "New hero",
            postImage: "5"
        )
    ]
}
