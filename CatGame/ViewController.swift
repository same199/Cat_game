//
//  ViewController.swift
//  CatGame
//
//  Created by LizOk&Same on 28.10.25.
//

import UIKit

class ViewController: UIViewController {
    
    @IBOutlet weak var catButton: UIButton!
    let buttonSize: CGFloat = 100
    override func viewDidLoad() {
        super.viewDidLoad()
        catButton.setTitle("Pi pi", for: .normal)
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
                createCircle()
    }
    @IBAction func circleRandomMove(_ sender: UIButton) {
        moveCircle()
    }
    
    func createCircle(){
        let borderX = view.frame.width - buttonSize
        let borderY = view.frame.height - buttonSize
        let randomX = CGFloat.random(in: 0...borderX)
        let randomY = CGFloat.random(in: 0...borderY)
        self.catButton.frame = CGRect(x: randomX, y: randomY, width: buttonSize, height: buttonSize)
        self.catButton.layer.cornerRadius = buttonSize / 2
    }
    
    func moveCircle(){
        let borderX = view.frame.width - buttonSize
        let borderY = view.frame.height - buttonSize
        let randomX = CGFloat.random(in: 0...borderX)
        let randomY = CGFloat.random(in: 0...borderY)
        self.catButton.frame = CGRect(x: randomX, y: randomY, width: buttonSize, height: buttonSize)
    }
    
}

