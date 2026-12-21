//
//  PostStorage.swift
//  Level1
//
//  Created by Gorobets Oleg on 18.12.2026.
//
import UIKit
/// Data Storage for an array of posts
enum ContentStorage {
    static let content: [Post] = [
        Post(
            title: "The sun tree post",
            description: "Beautiful tree in the middle of a field covered with grass with the tree line in the background",
            image: "1"
        ),
        Post(
            title: "Anime Naruto",
            description: "Uchiha Sasuke",
            image: "2"
        ),
        Post(
            title: "Anime Slime",
            description: "Rimuru Tempest",
            image: "3"
        ),
        Post(
            title: "Business",
            description: "Discord channel",
            image: "4"
        ),
        Post(
            title: "Star Wars",
            description: "New hero",
            image: "5"
        )
    ]
}
