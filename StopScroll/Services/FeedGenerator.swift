import Foundation

struct FeedGenerator {
    static let microActions: [String] = [
        "Drink a glass of water",
        "Take 3 deep breaths",
        "Stand up and stretch",
        "Roll your shoulders back",
        "Look away from the screen for 20 seconds",
        "Unclench your jaw",
        "Straighten your posture",
        "Take a slow breath in through your nose",
        "Wiggle your toes",
        "Relax your forehead",
        "Drop your shoulders away from your ears",
        "Close your eyes for 10 seconds",
        "Stretch your neck to each side",
        "Place your feet flat on the floor",
        "Soften your gaze",
        "Notice 3 things you can hear",
        "Feel the weight of your body in your seat",
        "Flex and release your hands",
        "Check your breathing pace",
        "Notice where you hold tension"
    ]

    static let microKnowledge: [String] = [
        "Most decisions are reversible. Act accordingly.",
        "Complexity is a form of laziness. Simplicity requires effort.",
        "What you measure tends to improve. Choose metrics carefully.",
        "The best time to plant a tree was 20 years ago. The second best is now.",
        "Consistency compounds. Small daily gains beat occasional heroics.",
        "Constraints breed creativity. Abundance breeds complacency.",
        "You remember what you pay attention to. Attention is memory.",
        "The map is not the territory. Models simplify reality.",
        "Sunk costs are irrelevant to future decisions.",
        "First principles thinking: question every assumption.",
        "Inversion: consider what to avoid, not just what to pursue.",
        "Second-order thinking: then what happens after that?",
        "The bottleneck determines the throughput of the system.",
        "Leverage: some inputs produce disproportionate outputs.",
        "Optionality: keep doors open when the cost is low.",
        "Feedback loops: outputs become inputs. Watch for cycles.",
        "Survivorship bias: you only see what made it through.",
        "Opportunity cost: choosing one thing means not choosing another.",
        "Pareto principle: roughly 80% of effects come from 20% of causes.",
        "Regression to the mean: extremes tend to moderate over time."
    ]

    static let reflectionPrompts: [String] = [
        "What are you avoiding right now?",
        "What would make today feel complete?",
        "What is one thing you are grateful for?",
        "What decision have you been postponing?",
        "What is taking up mental space unnecessarily?",
        "What would you do if you knew you could not fail?",
        "What is one thing you can let go of?",
        "What is draining your energy lately?",
        "What have you been meaning to start?",
        "What would your future self thank you for doing today?",
        "What assumption are you making that might be wrong?",
        "What is the smallest step you can take right now?",
        "What do you need to hear right now?",
        "What boundary do you need to set?",
        "What are you pretending not to know?"
    ]

    static func generateItem() -> FeedItem {
        let typeRoll = Int.random(in: 0..<10)

        if typeRoll < 4 {
            let content = microActions.randomElement() ?? microActions[0]
            return FeedItem(type: .microAction, content: content)
        } else if typeRoll < 7 {
            let content = microKnowledge.randomElement() ?? microKnowledge[0]
            return FeedItem(type: .microKnowledge, content: content)
        } else {
            let prompt = reflectionPrompts.randomElement() ?? reflectionPrompts[0]
            return FeedItem(type: .reflection, content: prompt, prompt: prompt)
        }
    }

    static func generateBatch(count: Int) -> [FeedItem] {
        (0..<count).map { _ in generateItem() }
    }
}
