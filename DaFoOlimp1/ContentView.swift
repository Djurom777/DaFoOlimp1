//
//  ContentView.swift
//  Mysteries of Olympus
//
//  Created by IGOR on 29/08/2025.
//

import SwiftUI

// MARK: - Color Palette
extension Color {
    static let graniteBlack = Color(red: 0.055, green: 0.055, blue: 0.055) // #0e0e0e
    static let royalGold = Color(red: 0.831, green: 0.686, blue: 0.216) // #d4af37
    static let skyBlue = Color(red: 0.122, green: 0.231, blue: 0.451) // #1f3b73
    static let emeraldGreen = Color(red: 0.133, green: 0.545, blue: 0.133) // #228b22
    static let marbleWhite = Color(red: 0.961, green: 0.961, blue: 0.961) // #f5f5f5
    static let headerGold = Color(red: 1.0, green: 0.843, blue: 0.0) // #ffd700
}

// MARK: - iOS 15.6 Compatible Extensions
extension Animation {
    static func easeInOutRepeatForever(duration: Double) -> Animation {
        Animation.easeInOut(duration: duration).repeatForever(autoreverses: true)
    }
}

// MARK: - App State
enum AppScreen {
    case onboarding
    case main
    case history
    case miniGames
    case rulerGame
    case gods
}

// MARK: - Main Content View
struct ContentView: View {
    @State private var currentScreen: AppScreen = .onboarding
    @State private var showOnboarding = true
    
    var body: some View {
        ZStack {
            // Background gradient
            LinearGradient(
                colors: [Color.graniteBlack, Color.graniteBlack.opacity(0.8)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            // Main content
            Group {
                switch currentScreen {
                case .onboarding:
                    OnboardingView(onComplete: {
                        withAnimation(.easeInOut(duration: 0.8)) {
                            currentScreen = .main
                            showOnboarding = false
                        }
                    })
                case .main:
                    MainScreenView(onNavigate: { screen in
                        withAnimation(.easeInOut(duration: 0.5)) {
                            currentScreen = screen
                        }
                    })
                case .history:
                    HistoryView(onBack: {
                        withAnimation(.easeInOut(duration: 0.5)) {
                            currentScreen = .main
                        }
                    })
                case .miniGames:
                    MiniGamesView(onBack: {
                        withAnimation(.easeInOut(duration: 0.5)) {
                            currentScreen = .main
                        }
                    })
                case .rulerGame:
                    RulerGameView(onBack: {
                        withAnimation(.easeInOut(duration: 0.5)) {
                            currentScreen = .main
                        }
                    })
                case .gods:
                    GodsView(onBack: {
                        withAnimation(.easeInOut(duration: 0.5)) {
                            currentScreen = .main
                        }
                    })
                }
            }
        }
        .preferredColorScheme(.dark)
    }
}

// MARK: - Onboarding View
struct OnboardingView: View {
    let onComplete: () -> Void
    @State private var currentPage = 0
    @State private var showGlow = false
    
    private let pages = [
        ("Discover Ancient Knowledge", "Uncover the mysteries of ancient civilizations and divine wisdom", "🏛️"),
        ("Challenge Yourself with Mystical Mini-Games", "Test your knowledge with engaging quizzes and puzzles", "⚡"),
        ("Become a Keeper of Legends", "Master the stories of gods and heroes from antiquity", "👑")
    ]
    
    var body: some View {
        VStack(spacing: 0) {
            Spacer()
            
            // Temple symbol with glow effect
            Text(pages[currentPage].2)
                .font(.system(size: 120))
                .scaleEffect(showGlow ? 1.1 : 1.0)
                .shadow(color: .royalGold, radius: showGlow ? 20 : 10)
                .animation(.easeInOutRepeatForever(duration: 2.0), value: showGlow)
                .onAppear {
                    showGlow = true
                }
            
            Spacer().frame(height: 60)
            
            // Title
            Text(pages[currentPage].0)
                .font(.system(size: 28, weight: .bold, design: .serif))
                .foregroundColor(.headerGold)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 30)
            
            Spacer().frame(height: 30)
            
            // Description
            Text(pages[currentPage].1)
                .font(.system(size: 18, weight: .medium))
                .foregroundColor(.marbleWhite)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 40)
                .lineSpacing(4)
            
            Spacer()
            
            // Page indicators
            HStack(spacing: 12) {
                ForEach(0..<pages.count, id: \.self) { index in
                    Circle()
                        .fill(index == currentPage ? Color.royalGold : Color.royalGold.opacity(0.3))
                        .frame(width: 10, height: 10)
                        .scaleEffect(index == currentPage ? 1.2 : 1.0)
                        .animation(.easeInOut(duration: 0.3), value: currentPage)
                }
            }
            .padding(.bottom, 40)
            
            // Action button
            if currentPage < pages.count - 1 {
                Button(action: {
                    withAnimation(.easeInOut(duration: 0.5)) {
                        currentPage += 1
                    }
                }) {
                    Text("Continue")
                        .font(.system(size: 20, weight: .semibold))
                        .foregroundColor(.graniteBlack)
                        .frame(maxWidth: .infinity)
                        .frame(height: 56)
                        .background(
                            RoundedRectangle(cornerRadius: 28)
                                .fill(Color.royalGold)
                                .shadow(color: .royalGold.opacity(0.3), radius: 10, x: 0, y: 4)
                        )
                }
                .padding(.horizontal, 40)
                .padding(.bottom, 50)
            } else {
                Button(action: onComplete) {
                    Text("Start the Journey")
                        .font(.system(size: 20, weight: .semibold))
                        .foregroundColor(.graniteBlack)
                        .frame(maxWidth: .infinity)
                        .frame(height: 56)
                        .background(
                            RoundedRectangle(cornerRadius: 28)
                                .fill(Color.royalGold)
                                .shadow(color: .royalGold.opacity(0.5), radius: 15, x: 0, y: 6)
                        )
                }
                .padding(.horizontal, 40)
                .padding(.bottom, 50)
                .scaleEffect(showGlow ? 1.05 : 1.0)
                .animation(.easeInOutRepeatForever(duration: 1.5), value: showGlow)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

// MARK: - Main Screen View
struct MainScreenView: View {
    let onNavigate: (AppScreen) -> Void
    @State private var currentQuoteIndex = 0
    @State private var showQuote = true
    
    private let quotes = [
        ("The unexamined life is not worth living.", "Socrates"),
        ("Egypt is the gift of the Nile.", "Herodotus"),
        ("Know thyself.", "Oracle at Delphi"),
        ("Wisdom begins in wonder.", "Socrates"),
        ("The gods help those who help themselves.", "Aeschylus")
    ]
    
    var body: some View {
        VStack(spacing: 0) {
            // Header with rotating quotes
            VStack(spacing: 16) {
                Text("Mysteries of Olympus")
                    .font(.system(size: 32, weight: .bold, design: .serif))
                    .foregroundColor(.headerGold)
                    .shadow(color: .royalGold.opacity(0.3), radius: 5, x: 0, y: 2)
                
                VStack(spacing: 8) {
                    Text(quotes[currentQuoteIndex].0)
                        .font(.system(size: 16, weight: .medium, design: .serif))
                        .foregroundColor(.marbleWhite)
                        .multilineTextAlignment(.center)
                        .opacity(showQuote ? 1.0 : 0.0)
                        .animation(.easeInOut(duration: 0.5), value: showQuote)
                    
                    Text("— \(quotes[currentQuoteIndex].1)")
                        .font(.system(size: 14, weight: .regular, design: .serif))
                        .foregroundColor(.royalGold)
                        .opacity(showQuote ? 1.0 : 0.0)
                        .animation(.easeInOut(duration: 0.5), value: showQuote)
                }
                .frame(height: 60)
            }
            .padding(.top, 60)
            .padding(.horizontal, 30)
            
            Spacer()
            
            // Navigation buttons
            VStack(spacing: 20) {
                NavigationButton(
                    title: "History",
                    subtitle: "Ancient Knowledge",
                    icon: "🏛️",
                    action: { onNavigate(.history) }
                )
                
                NavigationButton(
                    title: "Wisdom Quiz",
                    subtitle: "Test Your Knowledge",
                    icon: "⚡",
                    action: { onNavigate(.miniGames) }
                )
                
                NavigationButton(
                    title: "Guess the Ruler",
                    subtitle: "Egyptian Pharaohs",
                    icon: "👤",
                    action: { onNavigate(.rulerGame) }
                )
                
                NavigationButton(
                    title: "Olympian Gods",
                    subtitle: "Divine Gallery",
                    icon: "👑",
                    action: { onNavigate(.gods) }
                )
            }
            .padding(.horizontal, 30)
            
            Spacer()
        }
        .onAppear {
            startQuoteRotation()
        }
    }
    
    private func startQuoteRotation() {
        Timer.scheduledTimer(withTimeInterval: 4.0, repeats: true) { _ in
            withAnimation(.easeInOut(duration: 0.3)) {
                showQuote = false
            }
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                currentQuoteIndex = (currentQuoteIndex + 1) % quotes.count
                withAnimation(.easeInOut(duration: 0.3)) {
                    showQuote = true
                }
            }
        }
    }
}

// MARK: - Navigation Button
struct NavigationButton: View {
    let title: String
    let subtitle: String
    let icon: String
    let action: () -> Void
    @State private var isPressed = false
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 20) {
                Text(icon)
                    .font(.system(size: 40))
                    .frame(width: 60, height: 60)
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(title)
                        .font(.system(size: 22, weight: .bold))
                        .foregroundColor(.headerGold)
                    
                    Text(subtitle)
                        .font(.system(size: 16, weight: .medium))
                        .foregroundColor(.marbleWhite.opacity(0.8))
                }
                
                Spacer()
                
                Image(systemName: "chevron.right")
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundColor(.royalGold)
            }
            .padding(.horizontal, 24)
            .padding(.vertical, 20)
            .background(
                RoundedRectangle(cornerRadius: 16)
                    .fill(Color.graniteBlack.opacity(0.6))
                    .overlay(
                        RoundedRectangle(cornerRadius: 16)
                            .stroke(Color.royalGold.opacity(0.3), lineWidth: 1)
                    )
                    .shadow(color: .royalGold.opacity(0.2), radius: 8, x: 0, y: 4)
            )
        }
        .scaleEffect(isPressed ? 0.95 : 1.0)
        .onLongPressGesture(minimumDuration: 0, maximumDistance: .infinity, pressing: { pressing in
            withAnimation(.easeInOut(duration: 0.1)) {
                isPressed = pressing
            }
        }, perform: {})
    }
}

// MARK: - History View
struct HistoryView: View {
    let onBack: () -> Void
    
    private let articles = [
        Article(
            title: "The Construction of the Great Pyramid",
            content: "The Great Pyramid of Giza, built for Pharaoh Khufu around 2560 BC, remains one of the Seven Wonders of the Ancient World. It was constructed using over 2 million limestone blocks, each weighing several tons. Scholars believe ramps and precise engineering techniques allowed workers to build the pyramid in just 20 years. The pyramid aligned perfectly with the cardinal points, symbolizing the Pharaoh's divine connection to the cosmos.",
            icon: "🏺",
            category: "Ancient Egypt"
        ),
        Article(
            title: "The Myth of Zeus and the Thunderbolt",
            content: "Zeus, the ruler of Olympus, overthrew his father Cronus with the help of his brothers Poseidon and Hades. Armed with thunderbolts forged by the Cyclopes, Zeus established his rule as the god of the sky. His thunderbolts symbolized power, divine justice, and authority over both gods and mortals.",
            icon: "⚡",
            category: "Greek Mythology"
        ),
        Article(
            title: "The Secrets of the Sphinx",
            content: "The Great Sphinx of Giza, carved from limestone, has the body of a lion and the head of a Pharaoh. Ancient Egyptians considered it a guardian of temples and tombs. Legends suggest the Sphinx posed riddles to travelers, and those who could not answer were punished. The famous 'Riddle of the Sphinx' later appeared in Greek mythology through the story of Oedipus.",
            icon: "🦁",
            category: "Ancient Egypt"
        ),
        Article(
            title: "Athena: Wisdom and War",
            content: "Athena, goddess of wisdom and strategy, was born from Zeus's head, fully armed. She represented intelligence in warfare rather than brute force. The city of Athens was named in her honor after she gifted the olive tree, symbolizing peace and prosperity. Athena became a model for rational leadership and creative arts.",
            icon: "🦉",
            category: "Greek Mythology"
        )
    ]
    
    var body: some View {
        VStack(spacing: 0) {
            // Header
            HStack {
                Button(action: onBack) {
                    Image(systemName: "chevron.left")
                        .font(.system(size: 20, weight: .semibold))
                        .foregroundColor(.royalGold)
                }
                
                Spacer()
                
                Text("Ancient History")
                    .font(.system(size: 24, weight: .bold, design: .serif))
                    .foregroundColor(.headerGold)
                
                Spacer()
                
                // Invisible spacer for centering
                Image(systemName: "chevron.left")
                    .font(.system(size: 20, weight: .semibold))
                    .foregroundColor(.clear)
            }
            .padding(.horizontal, 20)
            .padding(.top, 60)
            .padding(.bottom, 20)
            
            // Articles list
            ScrollView {
                LazyVStack(spacing: 16) {
                    ForEach(articles.indices, id: \.self) { index in
                        ArticleCard(article: articles[index])
                            .padding(.horizontal, 20)
                    }
                }
                .padding(.vertical, 10)
            }
        }
    }
}

// MARK: - Article Model
struct Article {
    let title: String
    let content: String
    let icon: String
    let category: String
}

// MARK: - Article Card
struct ArticleCard: View {
    let article: Article
    @State private var isExpanded = false
    
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            // Header
            HStack(spacing: 16) {
                Text(article.icon)
                    .font(.system(size: 32))
                    .frame(width: 50, height: 50)
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(article.title)
                        .font(.system(size: 18, weight: .bold))
                        .foregroundColor(.headerGold)
                        .multilineTextAlignment(.leading)
                    
                    Text(article.category)
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(.royalGold)
                }
                
                Spacer()
                
                Button(action: {
                    withAnimation(.easeInOut(duration: 0.3)) {
                        isExpanded.toggle()
                    }
                }) {
                    Image(systemName: isExpanded ? "chevron.up" : "chevron.down")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(.royalGold)
                }
            }
            .padding(20)
            
            // Content
            if isExpanded {
                VStack(alignment: .leading, spacing: 12) {
                    Rectangle()
                        .fill(Color.royalGold.opacity(0.3))
                        .frame(height: 1)
                        .padding(.horizontal, 20)
                    
                    Text(article.content)
                        .font(.system(size: 16, weight: .regular))
                        .foregroundColor(.marbleWhite)
                        .lineSpacing(4)
                        .padding(.horizontal, 20)
                        .padding(.bottom, 20)
                }
                .transition(.opacity.combined(with: .move(edge: .top)))
            }
        }
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.graniteBlack.opacity(0.6))
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(Color.royalGold.opacity(0.3), lineWidth: 1)
                )
                .shadow(color: .royalGold.opacity(0.1), radius: 8, x: 0, y: 4)
        )
    }
}

// MARK: - Mini Games View
struct MiniGamesView: View {
    let onBack: () -> Void
    @State private var currentQuestionIndex = 0
    @State private var selectedAnswer: Int? = nil
    @State private var showFeedback = false
    @State private var wisdomPoints = 0
    @State private var showCorrectAnswer = false
    @State private var quizCompleted = false
    
    private let questions = [
        Question(
            text: "Which god ruled the Underworld?",
            options: ["Hades", "Apollo", "Hermes"],
            correctAnswer: 0,
            explanation: "Hades was the ruler of the Underworld and the dead in Greek mythology."
        ),
        Question(
            text: "What was the role of the Sphinx in Egyptian culture?",
            options: ["Guardian of temples", "A trade symbol", "A form of currency"],
            correctAnswer: 0,
            explanation: "The Sphinx served as a guardian of temples and tombs in ancient Egypt."
        ),
        Question(
            text: "Which goddess gave Athens the olive tree?",
            options: ["Hera", "Athena", "Aphrodite"],
            correctAnswer: 1,
            explanation: "Athena gifted the olive tree to Athens, symbolizing peace and prosperity."
        ),
        Question(
            text: "The Great Pyramid was built for which Pharaoh?",
            options: ["Ramses II", "Khufu", "Tutankhamun"],
            correctAnswer: 1,
            explanation: "The Great Pyramid of Giza was built for Pharaoh Khufu around 2560 BC."
        ),
        Question(
            text: "Who was Zeus's wife and queen of the gods?",
            options: ["Aphrodite", "Hera", "Demeter"],
            correctAnswer: 1,
            explanation: "Hera was Zeus's wife and the queen of the Olympian gods, goddess of marriage and family."
        ),
        Question(
            text: "What material were the pyramids primarily built from?",
            options: ["Limestone", "Granite", "Sandstone"],
            correctAnswer: 0,
            explanation: "The pyramids were primarily built from limestone blocks, with some granite used for internal chambers."
        ),
        Question(
            text: "Which god was known as the messenger of the gods?",
            options: ["Apollo", "Hermes", "Ares"],
            correctAnswer: 1,
            explanation: "Hermes was the messenger god, known for his winged sandals and ability to travel between worlds."
        ),
        Question(
            text: "What was the ancient Egyptian writing system called?",
            options: ["Cuneiform", "Hieroglyphs", "Linear A"],
            correctAnswer: 1,
            explanation: "Hieroglyphs were the formal writing system used in ancient Egypt, combining logographic and alphabetic elements."
        ),
        Question(
            text: "Who was the god of the sea in Greek mythology?",
            options: ["Poseidon", "Hades", "Dionysus"],
            correctAnswer: 0,
            explanation: "Poseidon was the god of the sea, earthquakes, and horses, brother to Zeus and Hades."
        ),
        Question(
            text: "Which river was considered the lifeblood of ancient Egypt?",
            options: ["Euphrates", "Nile", "Tigris"],
            correctAnswer: 1,
            explanation: "The Nile River was essential to Egyptian civilization, providing water, fertile soil, and transportation."
        ),
        Question(
            text: "Who was the goddess of love and beauty?",
            options: ["Artemis", "Aphrodite", "Hestia"],
            correctAnswer: 1,
            explanation: "Aphrodite was the goddess of love, beauty, and pleasure in Greek mythology."
        ),
        Question(
            text: "What was the purpose of mummification in ancient Egypt?",
            options: ["Religious ceremony", "Preserve the body for afterlife", "Show wealth"],
            correctAnswer: 1,
            explanation: "Mummification preserved the body for the afterlife, as Egyptians believed the soul needed the body in the next world."
        ),
        Question(
            text: "Which god was associated with wine and celebration?",
            options: ["Apollo", "Dionysus", "Hermes"],
            correctAnswer: 1,
            explanation: "Dionysus was the god of wine, festivities, and theater, known for wild celebrations and ecstasy."
        ),
        Question(
            text: "What were the Egyptian pharaohs considered to be?",
            options: ["Military leaders", "Living gods", "Elected officials"],
            correctAnswer: 1,
            explanation: "Pharaohs were considered living gods, divine rulers who served as intermediaries between gods and people."
        ),
        Question(
            text: "Who was the goddess of the hunt and the moon?",
            options: ["Artemis", "Athena", "Hera"],
            correctAnswer: 0,
            explanation: "Artemis was the goddess of the hunt, wilderness, and the moon, twin sister of Apollo."
        )
    ]
    
    var body: some View {
        VStack(spacing: 0) {
            // Header
            HStack {
                Button(action: onBack) {
                    Image(systemName: "chevron.left")
                        .font(.system(size: 20, weight: .semibold))
                        .foregroundColor(.royalGold)
                }
                
                Spacer()
                
                Text("Wisdom Quest")
                    .font(.system(size: 24, weight: .bold, design: .serif))
                    .foregroundColor(.headerGold)
                
                Spacer()
                
                // Wisdom Points
                HStack(spacing: 4) {
                    Text("⭐")
                        .font(.system(size: 16))
                    Text("\(wisdomPoints)")
                        .font(.system(size: 16, weight: .bold))
                        .foregroundColor(.headerGold)
                }
            }
            .padding(.horizontal, 20)
            .padding(.top, 60)
            .padding(.bottom, 20)
            
            if quizCompleted {
                // Completion view
                VStack(spacing: 30) {
                    Spacer()
                    
                    Text("🏆")
                        .font(.system(size: 80))
                        .scaleEffect(showFeedback ? 1.1 : 1.0)
                        .animation(.easeInOutRepeatForever(duration: 1.0), value: showFeedback)
                    
                    Text("Quest Complete!")
                        .font(.system(size: 28, weight: .bold, design: .serif))
                        .foregroundColor(.headerGold)
                    
                    Text("You earned \(wisdomPoints) Wisdom Points")
                        .font(.system(size: 18, weight: .medium))
                        .foregroundColor(.marbleWhite)
                    
                    Button(action: restartQuiz) {
                        Text("Try Again")
                            .font(.system(size: 18, weight: .semibold))
                            .foregroundColor(.graniteBlack)
                            .frame(maxWidth: .infinity)
                            .frame(height: 50)
                            .background(
                                RoundedRectangle(cornerRadius: 25)
                                    .fill(Color.royalGold)
                                    .shadow(color: .royalGold.opacity(0.3), radius: 8, x: 0, y: 4)
                            )
                    }
                    .padding(.horizontal, 40)
                    
                    Spacer()
                }
                .onAppear {
                    showFeedback = true
                }
            } else {
                // Quiz content
                VStack(spacing: 0) {
                    // Progress bar
                    HStack {
                        Text("Question \(currentQuestionIndex + 1) of \(questions.count)")
                            .font(.system(size: 16, weight: .medium))
                            .foregroundColor(.marbleWhite)
                        
                        Spacer()
                    }
                    .padding(.horizontal, 20)
                    .padding(.bottom, 10)
                    
                    GeometryReader { geometry in
                        RoundedRectangle(cornerRadius: 4)
                            .fill(Color.royalGold.opacity(0.3))
                            .frame(height: 8)
                            .overlay(
                                HStack {
                                    RoundedRectangle(cornerRadius: 4)
                                        .fill(Color.royalGold)
                                        .frame(width: geometry.size.width * CGFloat(currentQuestionIndex + 1) / CGFloat(questions.count))
                                    Spacer(minLength: 0)
                                }
                            )
                    }
                    .frame(height: 8)
                    .padding(.horizontal, 20)
                    .padding(.bottom, 30)
                    
                    // Question card
                    QuestionCard(
                        question: questions[currentQuestionIndex],
                        selectedAnswer: selectedAnswer,
                        showFeedback: showFeedback,
                        showCorrectAnswer: showCorrectAnswer,
                        onAnswerSelected: { answer in
                            selectedAnswer = answer
                            showFeedback = true
                            showCorrectAnswer = true
                            
                            if answer == questions[currentQuestionIndex].correctAnswer {
                                wisdomPoints += 10
                            }
                            
                            DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                                nextQuestion()
                            }
                        }
                    )
                    .padding(.horizontal, 20)
                    
                    Spacer()
                }
            }
        }
        .onAppear {
            showFeedback = false
        }
    }
    
    private func nextQuestion() {
        if currentQuestionIndex < questions.count - 1 {
            withAnimation(.easeInOut(duration: 0.3)) {
                currentQuestionIndex += 1
                selectedAnswer = nil
                showFeedback = false
                showCorrectAnswer = false
            }
        } else {
            withAnimation(.easeInOut(duration: 0.5)) {
                quizCompleted = true
            }
        }
    }
    
    private func restartQuiz() {
        withAnimation(.easeInOut(duration: 0.3)) {
            currentQuestionIndex = 0
            selectedAnswer = nil
            showFeedback = false
            showCorrectAnswer = false
            wisdomPoints = 0
            quizCompleted = false
        }
    }
}

// MARK: - Question Model
struct Question {
    let text: String
    let options: [String]
    let correctAnswer: Int
    let explanation: String
}

// MARK: - Question Card
struct QuestionCard: View {
    let question: Question
    let selectedAnswer: Int?
    let showFeedback: Bool
    let showCorrectAnswer: Bool
    let onAnswerSelected: (Int) -> Void
    
    var body: some View {
        VStack(alignment: .leading, spacing: 24) {
            // Question text
            Text(question.text)
                .font(.system(size: 20, weight: .bold, design: .serif))
                .foregroundColor(.headerGold)
                .multilineTextAlignment(.leading)
                .padding(.horizontal, 24)
                .padding(.top, 24)
            
            // Answer options
            VStack(spacing: 12) {
                ForEach(question.options.indices, id: \.self) { index in
                    AnswerButton(
                        text: question.options[index],
                        index: index,
                        isSelected: selectedAnswer == index,
                        isCorrect: index == question.correctAnswer,
                        showFeedback: showFeedback && showCorrectAnswer,
                        onTap: {
                            if selectedAnswer == nil {
                                onAnswerSelected(index)
                            }
                        }
                    )
                }
            }
            .padding(.horizontal, 24)
            
            // Explanation
            if showFeedback && showCorrectAnswer {
                VStack(alignment: .leading, spacing: 12) {
                    Rectangle()
                        .fill(Color.royalGold.opacity(0.3))
                        .frame(height: 1)
                    
                    Text(question.explanation)
                        .font(.system(size: 16, weight: .regular))
                        .foregroundColor(.marbleWhite)
                        .lineSpacing(4)
                }
                .padding(.horizontal, 24)
                .padding(.bottom, 24)
                .transition(.opacity.combined(with: .move(edge: .top)))
            } else {
                Spacer().frame(height: 24)
            }
        }
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(Color.graniteBlack.opacity(0.6))
                .overlay(
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(Color.royalGold.opacity(0.3), lineWidth: 1)
                )
                .shadow(color: .royalGold.opacity(0.1), radius: 12, x: 0, y: 6)
        )
    }
}

// MARK: - Answer Button
struct AnswerButton: View {
    let text: String
    let index: Int
    let isSelected: Bool
    let isCorrect: Bool
    let showFeedback: Bool
    let onTap: () -> Void
    
    private var backgroundColor: Color {
        if showFeedback {
            if isCorrect {
                return Color.emeraldGreen.opacity(0.3)
            } else if isSelected && !isCorrect {
                return Color.red.opacity(0.3)
            }
        }
        return Color.graniteBlack.opacity(0.4)
    }
    
    private var borderColor: Color {
        if showFeedback {
            if isCorrect {
                return Color.emeraldGreen
            } else if isSelected && !isCorrect {
                return Color.red
            }
        }
        return isSelected ? Color.royalGold : Color.royalGold.opacity(0.3)
    }
    
    var body: some View {
        Button(action: onTap) {
            HStack(spacing: 16) {
                Text("\(["A", "B", "C"][index])")
                    .font(.system(size: 16, weight: .bold))
                    .foregroundColor(.royalGold)
                    .frame(width: 24, height: 24)
                    .background(
                        Circle()
                            .fill(Color.royalGold.opacity(0.2))
                    )
                
                Text(text)
                    .font(.system(size: 16, weight: .medium))
                    .foregroundColor(.marbleWhite)
                    .multilineTextAlignment(.leading)
                
                Spacer()
                
                if showFeedback {
                    Image(systemName: isCorrect ? "checkmark.circle.fill" : (isSelected ? "xmark.circle.fill" : ""))
                        .font(.system(size: 20))
                        .foregroundColor(isCorrect ? .emeraldGreen : .red)
                }
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 16)
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(backgroundColor)
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(borderColor, lineWidth: 2)
                    )
            )
        }
        .disabled(showFeedback)
    }
}

// MARK: - Gods View
struct GodsView: View {
    let onBack: () -> Void
    
    private let gods = [
        God(
            name: "Zeus",
            title: "King of the Gods",
            symbol: "⚡",
            description: "Zeus ruled the sky, controlled storms, and ensured justice. He was worshipped as the protector of kings and oaths.",
            domain: "Sky & Thunder",
            color: Color.skyBlue
        ),
        God(
            name: "Athena",
            title: "Goddess of Wisdom",
            symbol: "🦉",
            description: "Athena inspired knowledge, arts, and strategic warfare. She embodied the harmony between intelligence and strength.",
            domain: "Wisdom & War",
            color: Color.emeraldGreen
        ),
        God(
            name: "Apollo",
            title: "God of the Sun",
            symbol: "🎵",
            description: "Apollo was associated with truth, healing, and inspiration. His oracle at Delphi guided leaders for centuries.",
            domain: "Music & Prophecy",
            color: Color.headerGold
        ),
        God(
            name: "Hades",
            title: "Lord of the Underworld",
            symbol: "💀",
            description: "Hades ruled the realm of the dead. Though feared, he was not evil, but rather a guardian of balance between life and death.",
            domain: "Death & Underworld",
            color: Color.marbleWhite
        )
    ]
    
    var body: some View {
        VStack(spacing: 0) {
            // Header
            HStack {
                Button(action: onBack) {
                    Image(systemName: "chevron.left")
                        .font(.system(size: 20, weight: .semibold))
                        .foregroundColor(.royalGold)
                }
                
                Spacer()
                
                Text("Olympian Gods")
                    .font(.system(size: 24, weight: .bold, design: .serif))
                    .foregroundColor(.headerGold)
                
                Spacer()
                
                // Invisible spacer for centering
                Image(systemName: "chevron.left")
                    .font(.system(size: 20, weight: .semibold))
                    .foregroundColor(.clear)
            }
            .padding(.horizontal, 20)
            .padding(.top, 60)
            .padding(.bottom, 20)
            
            // Gods grid
            ScrollView {
                LazyVGrid(columns: [
                    GridItem(.flexible(), spacing: 16),
                    GridItem(.flexible(), spacing: 16)
                ], spacing: 16) {
                    ForEach(gods.indices, id: \.self) { index in
                        GodCard(god: gods[index])
                    }
                }
                .padding(.horizontal, 20)
                .padding(.vertical, 10)
            }
        }
    }
}

// MARK: - God Model
struct God {
    let name: String
    let title: String
    let symbol: String
    let description: String
    let domain: String
    let color: Color
}

// MARK: - God Card
struct GodCard: View {
    let god: God
    @State private var isExpanded = false
    @State private var showGlow = false
    
    var body: some View {
        VStack(spacing: 0) {
            // Card content
            VStack(spacing: 16) {
                // Symbol with glow effect
                Text(god.symbol)
                    .font(.system(size: 50))
                    .scaleEffect(showGlow ? 1.1 : 1.0)
                    .shadow(color: god.color.opacity(0.6), radius: showGlow ? 15 : 8)
                    .animation(.easeInOutRepeatForever(duration: 2.0), value: showGlow)
                    .onAppear {
                        DispatchQueue.main.asyncAfter(deadline: .now() + Double.random(in: 0...1)) {
                            showGlow = true
                        }
                    }
                
                // Name and title
                VStack(spacing: 4) {
                    Text(god.name)
                        .font(.system(size: 20, weight: .bold, design: .serif))
                        .foregroundColor(.headerGold)
                    
                    Text(god.title)
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(god.color)
                        .multilineTextAlignment(.center)
                }
                
                // Domain
                Text(god.domain)
                    .font(.system(size: 12, weight: .medium))
                    .foregroundColor(.marbleWhite.opacity(0.8))
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(
                        RoundedRectangle(cornerRadius: 8)
                            .fill(god.color.opacity(0.2))
                    )
            }
            .padding(20)
            
            // Expandable description
            if isExpanded {
                VStack(spacing: 12) {
                    Rectangle()
                        .fill(god.color.opacity(0.3))
                        .frame(height: 1)
                        .padding(.horizontal, 20)
                    
                    Text(god.description)
                        .font(.system(size: 14, weight: .regular))
                        .foregroundColor(.marbleWhite)
                        .lineSpacing(3)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 20)
                        .padding(.bottom, 20)
                }
                .transition(.opacity.combined(with: .move(edge: .top)))
            }
        }
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(Color.graniteBlack.opacity(0.6))
                .overlay(
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(god.color.opacity(0.4), lineWidth: 1.5)
                )
                .shadow(color: god.color.opacity(0.2), radius: 10, x: 0, y: 5)
        )
        .onTapGesture {
            withAnimation(.easeInOut(duration: 0.3)) {
                isExpanded.toggle()
            }
        }
    }
}

// MARK: - Ruler Game View
struct RulerGameView: View {
    let onBack: () -> Void
    @State private var currentRulerIndex = 0
    @State private var selectedAnswer: Int? = nil
    @State private var showFeedback = false
    @State private var pharaohPoints = 0
    @State private var showCorrectAnswer = false
    @State private var gameCompleted = false
    
    private let rulers = [
        EgyptianRuler(
            name: "Tutankhamun",
            period: "1332-1323 BC",
            description: "The boy king who became pharaoh at age 9",
            symbol: "👑",
            options: ["Tutankhamun", "Ramses II", "Akhenaten"],
            correctAnswer: 0,
            explanation: "Tutankhamun, the famous boy king, ruled during the 18th Dynasty and is known for his intact tomb discovered in 1922."
        ),
        EgyptianRuler(
            name: "Cleopatra VII",
            period: "69-30 BC",
            description: "The last pharaoh of Egypt, known for her intelligence and political alliances",
            symbol: "👸",
            options: ["Nefertiti", "Cleopatra VII", "Hatshepsut"],
            correctAnswer: 1,
            explanation: "Cleopatra VII was the last active pharaoh of Ptolemaic Egypt, famous for her relationships with Julius Caesar and Mark Antony."
        ),
        EgyptianRuler(
            name: "Ramses II",
            period: "1279-1213 BC",
            description: "Known as Ramses the Great, one of the most powerful pharaohs",
            symbol: "⚔️",
            options: ["Khufu", "Ramses II", "Thutmose III"],
            correctAnswer: 1,
            explanation: "Ramses II ruled for 66 years and is remembered for his military campaigns and monumental building projects, including Abu Simbel."
        ),
        EgyptianRuler(
            name: "Hatshepsut",
            period: "1479-1458 BC",
            description: "One of the most successful female pharaohs in Egyptian history",
            symbol: "👩‍👑",
            options: ["Hatshepsut", "Nefertiti", "Ankhesenamun"],
            correctAnswer: 0,
            explanation: "Hatshepsut was one of the few female pharaohs who ruled Egypt for about 22 years, known for her peaceful reign and trade expeditions."
        ),
        EgyptianRuler(
            name: "Akhenaten",
            period: "1353-1336 BC",
            description: "The heretic pharaoh who introduced monotheism to Egypt",
            symbol: "☀️",
            options: ["Amenhotep III", "Akhenaten", "Seti I"],
            correctAnswer: 1,
            explanation: "Akhenaten revolutionized Egyptian religion by promoting the worship of Aten, the sun disk, and was the father of Tutankhamun."
        ),
        EgyptianRuler(
            name: "Khufu",
            period: "2589-2566 BC",
            description: "Builder of the Great Pyramid of Giza",
            symbol: "🔺",
            options: ["Khafre", "Khufu", "Menkaure"],
            correctAnswer: 1,
            explanation: "Khufu commissioned the Great Pyramid of Giza, one of the Seven Wonders of the Ancient World, during the Fourth Dynasty."
        ),
        EgyptianRuler(
            name: "Thutmose III",
            period: "1479-1425 BC",
            description: "Egypt's greatest military pharaoh and conqueror",
            symbol: "🏹",
            options: ["Thutmose III", "Amenhotep II", "Seti I"],
            correctAnswer: 0,
            explanation: "Thutmose III expanded Egypt's empire to its largest extent and is considered one of the greatest military strategists in history."
        ),
        EgyptianRuler(
            name: "Nefertiti",
            period: "1370-1330 BC",
            description: "Queen consort known for her beauty and religious reforms",
            symbol: "💎",
            options: ["Cleopatra", "Nefertiti", "Hatshepsut"],
            correctAnswer: 1,
            explanation: "Nefertiti was the queen consort of Akhenaten and played a prominent role in the religious revolution of ancient Egypt."
        )
    ]
    
    var body: some View {
        VStack(spacing: 0) {
            // Header
            HStack {
                Button(action: onBack) {
                    Image(systemName: "chevron.left")
                        .font(.system(size: 20, weight: .semibold))
                        .foregroundColor(.royalGold)
                }
                
                Spacer()
                
                Text("Guess the Ruler")
                    .font(.system(size: 24, weight: .bold, design: .serif))
                    .foregroundColor(.headerGold)
                
                Spacer()
                
                // Pharaoh Points
                HStack(spacing: 4) {
                    Text("👑")
                        .font(.system(size: 16))
                    Text("\(pharaohPoints)")
                        .font(.system(size: 16, weight: .bold))
                        .foregroundColor(.headerGold)
                }
            }
            .padding(.horizontal, 20)
            .padding(.top, 60)
            .padding(.bottom, 20)
            
            if gameCompleted {
                // Completion view
                VStack(spacing: 30) {
                    Spacer()
                    
                    Text("🏺")
                        .font(.system(size: 80))
                        .scaleEffect(showFeedback ? 1.1 : 1.0)
                        .animation(.easeInOutRepeatForever(duration: 1.0), value: showFeedback)
                    
                    Text("Pharaoh Master!")
                        .font(.system(size: 28, weight: .bold, design: .serif))
                        .foregroundColor(.headerGold)
                    
                    Text("You earned \(pharaohPoints) Pharaoh Points")
                        .font(.system(size: 18, weight: .medium))
                        .foregroundColor(.marbleWhite)
                    
                    Button(action: restartGame) {
                        Text("Play Again")
                            .font(.system(size: 18, weight: .semibold))
                            .foregroundColor(.graniteBlack)
                            .frame(maxWidth: .infinity)
                            .frame(height: 50)
                            .background(
                                RoundedRectangle(cornerRadius: 25)
                                    .fill(Color.royalGold)
                                    .shadow(color: .royalGold.opacity(0.3), radius: 8, x: 0, y: 4)
                            )
                    }
                    .padding(.horizontal, 40)
                    
                    Spacer()
                }
                .onAppear {
                    showFeedback = true
                }
            } else {
                // Game content
                VStack(spacing: 0) {
                    // Progress bar
                    HStack {
                        Text("Ruler \(currentRulerIndex + 1) of \(rulers.count)")
                            .font(.system(size: 16, weight: .medium))
                            .foregroundColor(.marbleWhite)
                        
                        Spacer()
                    }
                    .padding(.horizontal, 20)
                    .padding(.bottom, 10)
                    
                    GeometryReader { geometry in
                        RoundedRectangle(cornerRadius: 4)
                            .fill(Color.royalGold.opacity(0.3))
                            .frame(height: 8)
                            .overlay(
                                HStack {
                                    RoundedRectangle(cornerRadius: 4)
                                        .fill(Color.royalGold)
                                        .frame(width: geometry.size.width * CGFloat(currentRulerIndex + 1) / CGFloat(rulers.count))
                                    Spacer(minLength: 0)
                                }
                            )
                    }
                    .frame(height: 8)
                    .padding(.horizontal, 20)
                    .padding(.bottom, 30)
                    
                    // Ruler card
                    RulerCard(
                        ruler: rulers[currentRulerIndex],
                        selectedAnswer: selectedAnswer,
                        showFeedback: showFeedback,
                        showCorrectAnswer: showCorrectAnswer,
                        onAnswerSelected: { answer in
                            selectedAnswer = answer
                            showFeedback = true
                            showCorrectAnswer = true
                            
                            if answer == rulers[currentRulerIndex].correctAnswer {
                                pharaohPoints += 15
                            }
                            
                            DispatchQueue.main.asyncAfter(deadline: .now() + 2.5) {
                                nextRuler()
                            }
                        }
                    )
                    .padding(.horizontal, 20)
                    
                    Spacer()
                }
            }
        }
        .onAppear {
            showFeedback = false
        }
    }
    
    private func nextRuler() {
        if currentRulerIndex < rulers.count - 1 {
            withAnimation(.easeInOut(duration: 0.3)) {
                currentRulerIndex += 1
                selectedAnswer = nil
                showFeedback = false
                showCorrectAnswer = false
            }
        } else {
            withAnimation(.easeInOut(duration: 0.5)) {
                gameCompleted = true
            }
        }
    }
    
    private func restartGame() {
        withAnimation(.easeInOut(duration: 0.3)) {
            currentRulerIndex = 0
            selectedAnswer = nil
            showFeedback = false
            showCorrectAnswer = false
            pharaohPoints = 0
            gameCompleted = false
        }
    }
}

// MARK: - Egyptian Ruler Model
struct EgyptianRuler {
    let name: String
    let period: String
    let description: String
    let symbol: String
    let options: [String]
    let correctAnswer: Int
    let explanation: String
}

// MARK: - Ruler Card
struct RulerCard: View {
    let ruler: EgyptianRuler
    let selectedAnswer: Int?
    let showFeedback: Bool
    let showCorrectAnswer: Bool
    let onAnswerSelected: (Int) -> Void
    @State private var showGlow = false
    
    var body: some View {
        VStack(alignment: .leading, spacing: 24) {
            // Ruler info
            VStack(spacing: 16) {
                // Symbol with glow effect
                Text(ruler.symbol)
                    .font(.system(size: 60))
                    .scaleEffect(showGlow ? 1.1 : 1.0)
                    .shadow(color: .royalGold.opacity(0.6), radius: showGlow ? 15 : 8)
                    .animation(.easeInOutRepeatForever(duration: 2.0), value: showGlow)
                    .onAppear {
                        showGlow = true
                    }
                
                VStack(spacing: 8) {
                    Text(ruler.period)
                        .font(.system(size: 20, weight: .bold, design: .serif))
                        .foregroundColor(.headerGold)
                    
                    Text(ruler.description)
                        .font(.system(size: 16, weight: .medium))
                        .foregroundColor(.marbleWhite)
                        .multilineTextAlignment(.center)
                        .lineSpacing(4)
                }
            }
            .padding(.horizontal, 24)
            .padding(.top, 24)
            
            // Question
            Text("Who is this ruler?")
                .font(.system(size: 18, weight: .semibold, design: .serif))
                .foregroundColor(.headerGold)
                .padding(.horizontal, 24)
            
            // Answer options
            VStack(spacing: 12) {
                ForEach(ruler.options.indices, id: \.self) { index in
                    RulerAnswerButton(
                        text: ruler.options[index],
                        index: index,
                        isSelected: selectedAnswer == index,
                        isCorrect: index == ruler.correctAnswer,
                        showFeedback: showFeedback && showCorrectAnswer,
                        onTap: {
                            if selectedAnswer == nil {
                                onAnswerSelected(index)
                            }
                        }
                    )
                }
            }
            .padding(.horizontal, 24)
            
            // Explanation
            if showFeedback && showCorrectAnswer {
                VStack(alignment: .leading, spacing: 12) {
                    Rectangle()
                        .fill(Color.royalGold.opacity(0.3))
                        .frame(height: 1)
                    
                    Text(ruler.explanation)
                        .font(.system(size: 16, weight: .regular))
                        .foregroundColor(.marbleWhite)
                        .lineSpacing(4)
                }
                .padding(.horizontal, 24)
                .padding(.bottom, 24)
                .transition(.opacity.combined(with: .move(edge: .top)))
            } else {
                Spacer().frame(height: 24)
            }
        }
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(Color.graniteBlack.opacity(0.6))
                .overlay(
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(Color.royalGold.opacity(0.3), lineWidth: 1)
                )
                .shadow(color: .royalGold.opacity(0.1), radius: 12, x: 0, y: 6)
        )
    }
}

// MARK: - Ruler Answer Button
struct RulerAnswerButton: View {
    let text: String
    let index: Int
    let isSelected: Bool
    let isCorrect: Bool
    let showFeedback: Bool
    let onTap: () -> Void
    
    private var backgroundColor: Color {
        if showFeedback {
            if isCorrect {
                return Color.emeraldGreen.opacity(0.3)
            } else if isSelected && !isCorrect {
                return Color.red.opacity(0.3)
            }
        }
        return Color.graniteBlack.opacity(0.4)
    }
    
    private var borderColor: Color {
        if showFeedback {
            if isCorrect {
                return Color.emeraldGreen
            } else if isSelected && !isCorrect {
                return Color.red
            }
        }
        return isSelected ? Color.royalGold : Color.royalGold.opacity(0.3)
    }
    
    var body: some View {
        Button(action: onTap) {
            HStack(spacing: 16) {
                Text("👤")
                    .font(.system(size: 20))
                    .frame(width: 24, height: 24)
                
                Text(text)
                    .font(.system(size: 16, weight: .medium))
                    .foregroundColor(.marbleWhite)
                    .multilineTextAlignment(.leading)
                
                Spacer()
                
                if showFeedback {
                    Image(systemName: isCorrect ? "checkmark.circle.fill" : (isSelected ? "xmark.circle.fill" : ""))
                        .font(.system(size: 20))
                        .foregroundColor(isCorrect ? .emeraldGreen : .red)
                }
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 16)
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(backgroundColor)
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(borderColor, lineWidth: 2)
                    )
            )
        }
        .disabled(showFeedback)
    }
}

#Preview {
    ContentView()
}
