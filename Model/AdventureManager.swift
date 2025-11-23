//
//  AdventureManager.swift
//  MyAdventure
//
//  Created by user285473 on 11/21/25.
//

import Foundation

// One possible choice from a step
struct AdventureChoice {
    let text: String          // Text shown on the button
    let nextStepID: Int       // ID of the step this choice leads to
}

// A step in the adventure
struct AdventureStep {
    let id: Int
    let text: String          // Story text shown in the label
    let choices: [AdventureChoice]
    let isEnding: Bool        // true if this step is a final ending
    let isSuccess: Bool?      // true = good ending, false = bad, nil = not an ending
}

// Manages the current state of the adventure (MODEL)
class AdventureManager {
    
    private var steps: [Int: AdventureStep] = [:]
    private(set) var currentStepID: Int = 0
    
    init() {
        configureSteps()
    }
    
    private func configureSteps() {
        // Layer 0 – Start
        steps[0] = AdventureStep(
            id: 0,
            text: "You discover a map to Crystal Island. You can hire a sea captain or repair an old boat yourself.",
            choices: [
                AdventureChoice(text: "Hire the sea captain", nextStepID: 1),
                AdventureChoice(text: "Repair the old boat", nextStepID: 2)
            ],
            isEnding: false,
            isSuccess: nil
        )
        
        // Layer 1 – Path A
        steps[1] = AdventureStep(
            id: 1,
            text: "The captain knows a shortcut, but a storm is forming ahead.",
            choices: [
                AdventureChoice(text: "Trust the captain and sail into the storm", nextStepID: 4),
                AdventureChoice(text: "Avoid the storm and take the long way", nextStepID: 3)
            ],
            isEnding: false,
            isSuccess: nil
        )
        
        // Layer 1 – Path B
        steps[2] = AdventureStep(
            id: 2,
            text: "Your repaired boat is slow. A pirate ship appears on the horizon.",
            choices: [
                AdventureChoice(text: "Hide in a foggy cove", nextStepID: 3),
                AdventureChoice(text: "Surrender to the pirates", nextStepID: 5)
            ],
            isEnding: false,
            isSuccess: nil
        )
        
        // Layer 2 – Ending: Success
        steps[3] = AdventureStep(
            id: 3,
            text: "You safely reach Crystal Island and discover the treasure chest full of gold. You win!",
            choices: [],
            isEnding: true,
            isSuccess: true
        )
        
        // Layer 2 – Ending: Failure (storm)
        steps[4] = AdventureStep(
            id: 4,
            text: "The storm sinks your ship. You wash up on a deserted rock with no map. Your adventure ends here.",
            choices: [],
            isEnding: true,
            isSuccess: false
        )
        
        // Layer 2 – Ending: Failure (pirates)
        steps[5] = AdventureStep(
            id: 5,
            text: "The pirates steal your boat and your map. You are left floating on a piece of wood. Game over.",
            choices: [],
            isEnding: true,
            isSuccess: false
        )
    }
    
    func currentStep() -> AdventureStep {
        return steps[currentStepID]!
    }
    
    // Move to the next step given the index of the chosen option
    func choose(option index: Int) {
        let step = currentStep()
        guard index >= 0 && index < step.choices.count else { return }
        let choice = step.choices[index]
        currentStepID = choice.nextStepID
    }
    
    // Restart the adventure
    func restart() {
        currentStepID = 0
    }
}
