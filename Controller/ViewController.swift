//
//  ViewController.swift
//  MyAdventure
//
//  Created by user285473 on 11/21/25.
//

import UIKit

class ViewController: UIViewController {
    
    @IBOutlet weak var storyLabel: UILabel!
    @IBOutlet weak var choice1Button: UIButton!
    @IBOutlet weak var choice2Button: UIButton!
    
    // Model
    var manager = AdventureManager()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        updateUI()
    }
    
    // Both buttons use this one action (MVC: Controller responds to View)
    @IBAction func choiceButtonTapped(_ sender: UIButton) {
        let currentStep = manager.currentStep()
        
        // If we’re on an ending step, tapping any button restarts the game
        if currentStep.isEnding {
            manager.restart()
            updateUI()
            return
        }
        
        // Otherwise, figure out which button was pressed
        let choiceIndex = (sender == choice1Button) ? 0 : 1
        manager.choose(option: choiceIndex)
        
        // Update screen for the new step
        updateUI()
    }
    
    // Update all visible UI based on the current step (MVC: Controller → View)
    func updateUI() {
        let step = manager.currentStep()
        storyLabel.text = step.text
        
        if step.isEnding {
            // Ending screen: show result text and "Play Again" button
            choice1Button.setTitle("Play Again", for: .normal)
            choice1Button.isHidden = false
            choice2Button.isHidden = true
        } else {
            // Regular step: show two choices
            choice1Button.isHidden = false
            choice2Button.isHidden = false
            
            choice1Button.setTitle(step.choices[0].text, for: .normal)
            choice2Button.setTitle(step.choices[1].text, for: .normal)
        }
    }
}
