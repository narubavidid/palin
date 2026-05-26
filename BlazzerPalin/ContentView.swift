import SwiftUI

struct ContentView: View {
    @AppStorage("appLanguage") private var languageRaw = AppLanguage.english.rawValue
    @State private var selectedTab: AppTab = .home
    @State private var completedDrills = 0
    @State private var totalMinutes = 0
    @State private var matchLogs: [MatchLog] = MatchLog.samples

    private var language: AppLanguage {
        AppLanguage(rawValue: languageRaw) ?? .english
    }

    var body: some View {
        TabView(selection: $selectedTab) {
            HomeView(
                language: language,
                languageRaw: $languageRaw,
                selectedTab: $selectedTab,
                completedDrills: completedDrills,
                totalMinutes: totalMinutes,
                matchLogs: matchLogs
            )
            .tag(AppTab.home)
            .tabItem { Label(language.text(.tabHome), systemImage: "house.fill") }

            TrainingView(
                language: language,
                completedDrills: $completedDrills,
                totalMinutes: $totalMinutes
            )
            .tag(AppTab.training)
            .tabItem { Label(language.text(.tabDrills), systemImage: "figure.field.hockey") }

            OrigenView(language: language)
                .tag(AppTab.origen)
                .tabItem { Label(language.text(.origenTitle), systemImage: "book.closed.fill") }

            RulesView(language: language)
                .tag(AppTab.rules)
                .tabItem { Label(language.text(.tabRules), systemImage: "list.bullet.clipboard.fill") }

            MatchLogView(language: language, matchLogs: $matchLogs)
                .tag(AppTab.matches)
                .tabItem { Label(language.text(.tabStats), systemImage: "chart.bar.xaxis") }
        }
        .tint(.blazzerRed)
    }
}

enum AppTab {
    case home
    case training
    case origen
    case rules
    case matches
}

enum AppLanguage: String, CaseIterable, Identifiable {
    case english = "en"
    case portuguese = "pt"
    case spanish = "es"
    case french = "fr"

    var id: String { rawValue }

    var name: String {
        switch self {
        case .english: "English"
        case .portuguese: "Português"
        case .spanish: "Español"
        case .french: "Français"
        }
    }

    var shortName: String {
        switch self {
        case .english: "EN"
        case .portuguese: "PT"
        case .spanish: "ES"
        case .french: "FR"
        }
    }

    func text(_ key: L10nKey) -> String {
        key.value(for: self)
    }
}

enum L10nKey {
    case tabHome
    case tabDrills
    case tabRules
    case tabStats
    case homeTitle
    case homeSubtitle
    case todayPlan
    case continueTraining
    case startDrills
    case readOrigen
    case openRules
    case logMatch
    case language
    case weeklyPulse
    case drillsDone
    case minutes
    case matches
    case highScore
    case nextBest
    case culturalRoute
    case practicalGuide
    case homeCoachNote
    case trainingTitle
    case plan
    case equipment
    case howTo
    case coachingCues
    case commonMistake
    case start
    case pause
    case next
    case finishDrill
    case reactionGame
    case reactionGoal
    case tapTarget
    case lives
    case time
    case score
    case best
    case newGame
    case gameOver
    case miss
    case origenTitle
    case origenIntro
    case rulesTitle
    case rulesIntro
    case examples
    case matchStats
    case addMatch
    case teamA
    case teamB
    case focus
    case goals

    func value(for language: AppLanguage) -> String {
        switch "\(self)|\(language.rawValue)" {
        case "tabHome|en": return "Home"
        case "tabHome|pt": return "Início"
        case "tabHome|es": return "Inicio"
        case "tabHome|fr": return "Accueil"
        case "tabDrills|en": return "Drills"
        case "tabDrills|pt": return "Treinos"
        case "tabDrills|es": return "Ejercicios"
        case "tabDrills|fr": return "Exercices"
        case "tabRules|en": return "Rules"
        case "tabRules|pt": return "Regras"
        case "tabRules|es": return "Reglas"
        case "tabRules|fr": return "Règles"
        case "tabStats|en": return "Stats"
        case "tabStats|pt": return "Dados"
        case "tabStats|es": return "Datos"
        case "tabStats|fr": return "Stats"
        case "homeTitle|en": return "Blazzer Palin"
        case "homeTitle|pt": return "Blazzer Palin"
        case "homeTitle|es": return "Blazzer Palin"
        case "homeTitle|fr": return "Blazzer Palin"
        case "homeSubtitle|en": return "A cultural movement coach for stick control, footwork, reaction, and respectful learning."
        case "homeSubtitle|pt": return "Um treinador cultural de movimento para controle do bastão, pés, reação e aprendizado respeitoso."
        case "homeSubtitle|es": return "Un entrenador cultural de movimiento para control del bastón, pies, reacción y aprendizaje respetuoso."
        case "homeSubtitle|fr": return "Un coach culturel du mouvement pour le bâton, les appuis, la réaction et l'apprentissage respectueux."
        case "todayPlan|en": return "Today plan"
        case "todayPlan|pt": return "Plano de hoje"
        case "todayPlan|es": return "Plan de hoy"
        case "todayPlan|fr": return "Plan du jour"
        case "continueTraining|en": return "Continue training"
        case "continueTraining|pt": return "Continuar treino"
        case "continueTraining|es": return "Continuar entrenamiento"
        case "continueTraining|fr": return "Continuer"
        case "startDrills|en": return "Start drills"
        case "startDrills|pt": return "Iniciar treinos"
        case "startDrills|es": return "Iniciar ejercicios"
        case "startDrills|fr": return "Lancer les exercices"
        case "readOrigen|en": return "Learn origen"
        case "readOrigen|pt": return "Ver origem"
        case "readOrigen|es": return "Ver origen"
        case "readOrigen|fr": return "Voir l'origine"
        case "openRules|en": return "Open rules"
        case "openRules|pt": return "Abrir regras"
        case "openRules|es": return "Abrir reglas"
        case "openRules|fr": return "Ouvrir règles"
        case "logMatch|en": return "Log match"
        case "logMatch|pt": return "Registrar jogo"
        case "logMatch|es": return "Registrar partido"
        case "logMatch|fr": return "Noter match"
        case "language|en": return "Language"
        case "language|pt": return "Idioma"
        case "language|es": return "Idioma"
        case "language|fr": return "Langue"
        case "weeklyPulse|en": return "Training pulse"
        case "weeklyPulse|pt": return "Ritmo de treino"
        case "weeklyPulse|es": return "Ritmo de entrenamiento"
        case "weeklyPulse|fr": return "Rythme d'entraînement"
        case "drillsDone|en": return "Drills done"
        case "drillsDone|pt": return "Treinos feitos"
        case "drillsDone|es": return "Ejercicios hechos"
        case "drillsDone|fr": return "Exercices faits"
        case "minutes|en": return "Minutes"
        case "minutes|pt": return "Minutos"
        case "minutes|es": return "Minutos"
        case "minutes|fr": return "Minutes"
        case "matches|en": return "Matches"
        case "matches|pt": return "Jogos"
        case "matches|es": return "Partidos"
        case "matches|fr": return "Matchs"
        case "highScore|en": return "Reaction best"
        case "highScore|pt": return "Melhor reação"
        case "highScore|es": return "Mejor reacción"
        case "highScore|fr": return "Meilleure réaction"
        case "nextBest|en": return "Recommended next"
        case "nextBest|pt": return "Próximo sugerido"
        case "nextBest|es": return "Siguiente sugerido"
        case "nextBest|fr": return "Suite conseillée"
        case "culturalRoute|en": return "Cultural route"
        case "culturalRoute|pt": return "Rota cultural"
        case "culturalRoute|es": return "Ruta cultural"
        case "culturalRoute|fr": return "Parcours culturel"
        case "practicalGuide|en": return "Practical guide"
        case "practicalGuide|pt": return "Guia prático"
        case "practicalGuide|es": return "Guía práctica"
        case "practicalGuide|fr": return "Guide pratique"
        case "homeCoachNote|en": return "Use a broom handle indoors only with a soft ball or rolled socks. Keep swings low and space clear."
        case "homeCoachNote|pt": return "Use um cabo de vassoura em casa apenas com bola macia ou meias enroladas. Mantenha o golpe baixo e o espaço livre."
        case "homeCoachNote|es": return "Usa un palo de escoba en casa solo con pelota blanda o calcetines. Mantén el golpe bajo y el espacio libre."
        case "homeCoachNote|fr": return "Utilise un manche à balai seulement avec une balle souple ou des chaussettes. Garde le geste bas et l'espace libre."
        case "trainingTitle|en": return "Solo Drills"
        case "trainingTitle|pt": return "Treinos solo"
        case "trainingTitle|es": return "Ejercicios solo"
        case "trainingTitle|fr": return "Exercices solo"
        case "plan|en": return "Plan"
        case "plan|pt": return "Plano"
        case "plan|es": return "Plan"
        case "plan|fr": return "Plan"
        case "equipment|en": return "Equipment"
        case "equipment|pt": return "Equipamento"
        case "equipment|es": return "Equipo"
        case "equipment|fr": return "Matériel"
        case "howTo|en": return "How to do it"
        case "howTo|pt": return "Como fazer"
        case "howTo|es": return "Cómo hacerlo"
        case "howTo|fr": return "Comment faire"
        case "coachingCues|en": return "Coaching cues"
        case "coachingCues|pt": return "Dicas técnicas"
        case "coachingCues|es": return "Claves técnicas"
        case "coachingCues|fr": return "Repères techniques"
        case "commonMistake|en": return "Common mistake"
        case "commonMistake|pt": return "Erro comum"
        case "commonMistake|es": return "Error común"
        case "commonMistake|fr": return "Erreur fréquente"
        case "start|en": return "Start"
        case "start|pt": return "Iniciar"
        case "start|es": return "Iniciar"
        case "start|fr": return "Démarrer"
        case "pause|en": return "Pause"
        case "pause|pt": return "Pausa"
        case "pause|es": return "Pausa"
        case "pause|fr": return "Pause"
        case "next|en": return "Next"
        case "next|pt": return "Próximo"
        case "next|es": return "Siguiente"
        case "next|fr": return "Suivant"
        case "finishDrill|en": return "Finish drill"
        case "finishDrill|pt": return "Concluir treino"
        case "finishDrill|es": return "Terminar ejercicio"
        case "finishDrill|fr": return "Finir exercice"
        case "reactionGame|en": return "Reaction gate"
        case "reactionGame|pt": return "Porta de reação"
        case "reactionGame|es": return "Puerta de reacción"
        case "reactionGame|fr": return "Porte de réaction"
        case "reactionGoal|en": return "Tap the red gate before it changes. Wrong taps or late reactions cost a life."
        case "reactionGoal|pt": return "Toque a porta vermelha antes que ela mude. Erros ou atrasos custam uma vida."
        case "reactionGoal|es": return "Toca la puerta roja antes de que cambie. Errores o retrasos cuestan una vida."
        case "reactionGoal|fr": return "Touche la porte rouge avant qu'elle change. Erreur ou retard coûte une vie."
        case "tapTarget|en": return "Tap target"
        case "tapTarget|pt": return "Toque o alvo"
        case "tapTarget|es": return "Toca el objetivo"
        case "tapTarget|fr": return "Touche la cible"
        case "lives|en": return "Lives"
        case "lives|pt": return "Vidas"
        case "lives|es": return "Vidas"
        case "lives|fr": return "Vies"
        case "time|en": return "Time"
        case "time|pt": return "Tempo"
        case "time|es": return "Tiempo"
        case "time|fr": return "Temps"
        case "score|en": return "Score"
        case "score|pt": return "Pontos"
        case "score|es": return "Puntos"
        case "score|fr": return "Score"
        case "best|en": return "Best"
        case "best|pt": return "Melhor"
        case "best|es": return "Mejor"
        case "best|fr": return "Record"
        case "newGame|en": return "New game"
        case "newGame|pt": return "Novo jogo"
        case "newGame|es": return "Nuevo juego"
        case "newGame|fr": return "Nouvelle partie"
        case "gameOver|en": return "Game over"
        case "gameOver|pt": return "Fim de jogo"
        case "gameOver|es": return "Fin del juego"
        case "gameOver|fr": return "Partie terminée"
        case "miss|en": return "Miss"
        case "miss|pt": return "Erro"
        case "miss|es": return "Fallo"
        case "miss|fr": return "Raté"
        case "origenTitle|en": return "Origen"
        case "origenTitle|pt": return "Origem"
        case "origenTitle|es": return "Origen"
        case "origenTitle|fr": return "Origine"
        case "origenIntro|en": return "This section explains why palín matters: community, field, implements, memory, and modern practice."
        case "origenIntro|pt": return "Esta seção explica por que o palín importa: comunidade, campo, implementos, memória e prática atual."
        case "origenIntro|es": return "Esta sección explica por qué importa el palín: comunidad, cancha, implementos, memoria y práctica actual."
        case "origenIntro|fr": return "Cette section explique pourquoi le palín compte: communauté, terrain, objets, mémoire et pratique actuelle."
        case "rulesTitle|en": return "Match Rules"
        case "rulesTitle|pt": return "Regras do jogo"
        case "rulesTitle|es": return "Reglas del juego"
        case "rulesTitle|fr": return "Règles du jeu"
        case "rulesIntro|en": return "A practical field guide for adapted learning. Local communities may play with their own protocols."
        case "rulesIntro|pt": return "Um guia prático para aprendizado adaptado. Comunidades locais podem jogar com seus próprios protocolos."
        case "rulesIntro|es": return "Una guía práctica para aprendizaje adaptado. Las comunidades locales pueden jugar con sus propios protocolos."
        case "rulesIntro|fr": return "Un guide pratique pour apprendre. Les communautés locales peuvent jouer avec leurs propres protocoles."
        case "examples|en": return "Examples"
        case "examples|pt": return "Exemplos"
        case "examples|es": return "Ejemplos"
        case "examples|fr": return "Exemples"
        case "matchStats|en": return "Match Stats"
        case "matchStats|pt": return "Dados dos jogos"
        case "matchStats|es": return "Datos de partidos"
        case "matchStats|fr": return "Stats de match"
        case "addMatch|en": return "Add match"
        case "addMatch|pt": return "Adicionar jogo"
        case "addMatch|es": return "Añadir partido"
        case "addMatch|fr": return "Ajouter match"
        case "teamA|en": return "Team A"
        case "teamA|pt": return "Equipe A"
        case "teamA|es": return "Equipo A"
        case "teamA|fr": return "Équipe A"
        case "teamB|en": return "Team B"
        case "teamB|pt": return "Equipe B"
        case "teamB|es": return "Equipo B"
        case "teamB|fr": return "Équipe B"
        case "focus|en": return "Practice focus"
        case "focus|pt": return "Foco do treino"
        case "focus|es": return "Foco de práctica"
        case "focus|fr": return "Objectif"
        case "goals|en": return "Goals"
        case "goals|pt": return "Gols"
        case "goals|es": return "Goles"
        case "goals|fr": return "Points"
        default: return ""
        }
    }
}

struct HomeView: View {
    let language: AppLanguage
    @Binding var languageRaw: String
    @Binding var selectedTab: AppTab
    let completedDrills: Int
    let totalMinutes: Int
    let matchLogs: [MatchLog]
    @AppStorage("reactionHighScore") private var reactionHighScore = 0

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    HomeHero(language: language)

                    LanguageSelector(language: language, languageRaw: $languageRaw)

                    HomeActionGrid(language: language, selectedTab: $selectedTab)

                    MetricsStrip(
                        language: language,
                        completedDrills: completedDrills,
                        totalMinutes: totalMinutes,
                        matchCount: matchLogs.count,
                        highScore: reactionHighScore
                    )

                    TodayPlanCard(language: language, selectedTab: $selectedTab)

                    HomeMapPreview(language: language, selectedTab: $selectedTab)

                    CoachNote(text: language.text(.homeCoachNote))
                }
                .padding(18)
            }
            .background(Color.blazzerSurface)
            .navigationTitle(language.text(.homeTitle))
        }
    }
}

struct HomeHero: View {
    let language: AppLanguage

    var body: some View {
        ZStack(alignment: .bottomLeading) {
            LinearGradient(colors: [.blazzerPink, .blazzerRed, .blazzerOrange], startPoint: .topLeading, endPoint: .bottomTrailing)
            AngularFieldLines()
                .stroke(.white.opacity(0.18), style: StrokeStyle(lineWidth: 2, lineCap: .round))
                .padding(18)
            HStack(alignment: .bottom) {
                VStack(alignment: .leading, spacing: 14) {
                    Image("BrandLogo")
                        .resizable()
                        .scaledToFill()
                        .frame(width: 58, height: 58)
                        .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
                        .overlay {
                            RoundedRectangle(cornerRadius: 8, style: .continuous)
                                .stroke(.white.opacity(0.38), lineWidth: 1)
                        }
                        .shadow(color: .black.opacity(0.16), radius: 10, y: 5)
                    Text(language.text(.homeTitle))
                        .font(.system(size: 36, weight: .black, design: .rounded))
                        .foregroundStyle(.white)
                    Text(language.text(.homeSubtitle))
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(.white.opacity(0.86))
                        .fixedSize(horizontal: false, vertical: true)
                }
                Spacer()
                StickBadge()
                    .frame(width: 128, height: 128)
            }
            .padding(18)
        }
        .frame(minHeight: 270)
        .clipShape(RoundedRectangle(cornerRadius: 26, style: .continuous))
    }
}

struct LanguageSelector: View {
    let language: AppLanguage
    @Binding var languageRaw: String

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Label(language.text(.language), systemImage: "globe")
                .font(.headline.weight(.bold))
                .foregroundStyle(Color.blazzerInk)
            Picker(language.text(.language), selection: $languageRaw) {
                ForEach(AppLanguage.allCases) { item in
                    Text(item.name).tag(item.rawValue)
                }
            }
            .pickerStyle(.segmented)
        }
        .padding(14)
        .background(.white, in: RoundedRectangle(cornerRadius: 8, style: .continuous))
    }
}

struct HomeActionGrid: View {
    let language: AppLanguage
    @Binding var selectedTab: AppTab

    var body: some View {
        LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 10) {
            HomeActionButton(title: language.text(.startDrills), icon: "play.fill", color: .blazzerRed) {
                selectedTab = .training
            }
            HomeActionButton(title: language.text(.readOrigen), icon: "book.closed.fill", color: .blazzerBlue) {
                selectedTab = .origen
            }
            HomeActionButton(title: language.text(.openRules), icon: "whistle.fill", color: .blazzerOrange) {
                selectedTab = .rules
            }
            HomeActionButton(title: language.text(.logMatch), icon: "plus.circle.fill", color: .blazzerBlue) {
                selectedTab = .matches
            }
        }
    }
}

struct HomeActionButton: View {
    let title: String
    let icon: String
    let color: Color
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 10) {
                Image(systemName: icon)
                    .font(.headline.weight(.bold))
                    .frame(width: 34, height: 34)
                    .background(.white.opacity(0.18), in: RoundedRectangle(cornerRadius: 8))
                Text(title)
                    .font(.subheadline.weight(.bold))
                    .lineLimit(2)
                    .minimumScaleFactor(0.82)
                Spacer(minLength: 0)
            }
            .foregroundStyle(.white)
            .padding(12)
            .frame(height: 70)
            .background(color, in: RoundedRectangle(cornerRadius: 8, style: .continuous))
        }
        .buttonStyle(.plain)
    }
}

struct MetricsStrip: View {
    let language: AppLanguage
    let completedDrills: Int
    let totalMinutes: Int
    let matchCount: Int
    let highScore: Int

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(language.text(.weeklyPulse))
                .font(.headline.weight(.bold))
                .foregroundStyle(Color.blazzerInk)
            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 10) {
                MetricTile(value: "\(completedDrills)", label: language.text(.drillsDone), color: .blazzerRed, icon: "checkmark.circle.fill")
                MetricTile(value: "\(totalMinutes)", label: language.text(.minutes), color: .blazzerBlue, icon: "timer")
                MetricTile(value: "\(matchCount)", label: language.text(.matches), color: .blazzerOrange, icon: "sportscourt.fill")
                MetricTile(value: "\(highScore)", label: language.text(.highScore), color: .blazzerRed, icon: "bolt.fill")
            }
        }
    }
}

struct MetricTile: View {
    let value: String
    let label: String
    let color: Color
    let icon: String

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .font(.headline.weight(.black))
                .foregroundStyle(.white)
                .frame(width: 38, height: 38)
                .background(color, in: RoundedRectangle(cornerRadius: 8))
            VStack(alignment: .leading, spacing: 2) {
                Text(value)
                    .font(.title2.monospacedDigit().weight(.black))
                    .foregroundStyle(Color.blazzerInk)
                Text(label)
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(.secondary)
                    .lineLimit(2)
            }
            Spacer(minLength: 0)
        }
        .padding(12)
        .frame(height: 78)
        .background(.white, in: RoundedRectangle(cornerRadius: 8, style: .continuous))
    }
}

struct TodayPlanCard: View {
    let language: AppLanguage
    @Binding var selectedTab: AppTab

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack {
                Text(language.text(.todayPlan))
                    .font(.headline.weight(.bold))
                Spacer()
                Text("12 min")
                    .font(.caption.monospacedDigit().weight(.black))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 6)
                    .background(Color.blazzerRed.opacity(0.12), in: Capsule())
                    .foregroundStyle(Color.blazzerRed)
            }

            ForEach(HomePlanStep.steps(for: language)) { step in
                HStack(spacing: 12) {
                    Image(systemName: step.icon)
                        .foregroundStyle(.white)
                        .frame(width: 34, height: 34)
                        .background(step.color, in: RoundedRectangle(cornerRadius: 8))
                    VStack(alignment: .leading, spacing: 3) {
                        Text(step.title)
                            .font(.subheadline.weight(.bold))
                            .foregroundStyle(Color.blazzerInk)
                        Text(step.detail)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                    Spacer()
                }
            }

            Button {
                selectedTab = .training
            } label: {
                Label(language.text(.continueTraining), systemImage: "arrow.right.circle.fill")
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(PrimaryButtonStyle(color: .blazzerRed))
        }
        .padding(16)
        .background(.white, in: RoundedRectangle(cornerRadius: 8, style: .continuous))
    }
}

struct HomeMapPreview: View {
    let language: AppLanguage
    @Binding var selectedTab: AppTab

    var body: some View {
        HStack(spacing: 12) {
            Button {
                selectedTab = .origen
            } label: {
                VStack(alignment: .leading, spacing: 10) {
                    Text(language.text(.culturalRoute))
                        .font(.headline.weight(.black))
                    MiniTimeline()
                        .frame(height: 76)
                }
                .padding(14)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color.blazzerBlue, in: RoundedRectangle(cornerRadius: 8, style: .continuous))
                .foregroundStyle(.white)
            }
            .buttonStyle(.plain)

            Button {
                selectedTab = .rules
            } label: {
                VStack(alignment: .leading, spacing: 10) {
                    Text(language.text(.practicalGuide))
                        .font(.headline.weight(.black))
                    FieldDiagram()
                        .frame(height: 76)
                }
                .padding(14)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color.blazzerRed, in: RoundedRectangle(cornerRadius: 8, style: .continuous))
                .foregroundStyle(.white)
            }
            .buttonStyle(.plain)
        }
    }
}

struct CoachNote: View {
    let text: String

    var body: some View {
        Label {
            Text(text)
                .font(.subheadline)
                .foregroundStyle(Color.blazzerInk.opacity(0.78))
        } icon: {
            Image(systemName: "shield.lefthalf.filled")
                .foregroundStyle(Color.blazzerRed)
        }
        .padding(16)
        .background(Color.blazzerBlue.opacity(0.08), in: RoundedRectangle(cornerRadius: 8, style: .continuous))
    }
}

struct TrainingView: View {
    let language: AppLanguage
    @Binding var completedDrills: Int
    @Binding var totalMinutes: Int
    @State private var selectedPlan = DrillPlan.stickFlow
    @State private var activeDrillIndex = 0
    @State private var secondsLeft = DrillPlan.stickFlow.seconds
    @State private var isRunning = false
    private let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()

    private var activeDrill: Drill {
        selectedPlan.drills[activeDrillIndex]
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    Picker(language.text(.plan), selection: $selectedPlan) {
                        ForEach(DrillPlan.allCases) { plan in
                            Text(plan.title(for: language)).tag(plan)
                        }
                    }
                    .pickerStyle(.segmented)
                    .onChange(of: selectedPlan) { newPlan in
                        activeDrillIndex = 0
                        secondsLeft = newPlan.seconds
                        isRunning = false
                    }

                    DrillPlayer(
                        language: language,
                        plan: selectedPlan,
                        drill: activeDrill,
                        secondsLeft: secondsLeft,
                        isRunning: isRunning,
                        playAction: { isRunning.toggle() },
                        nextAction: { moveToNextDrill() },
                        finishAction: { completeDrill() }
                    )

                    DrillInstructionCard(language: language, drill: activeDrill)

                    DrillQueue(language: language, plan: selectedPlan, activeDrillIndex: $activeDrillIndex, secondsLeft: $secondsLeft, isRunning: $isRunning)

                    ReactionGameView(language: language)
                }
                .padding(18)
            }
            .background(Color.blazzerSurface)
            .navigationTitle(language.text(.trainingTitle))
            .onReceive(timer) { _ in
                guard isRunning else { return }
                if secondsLeft > 0 {
                    secondsLeft -= 1
                } else {
                    completeDrill()
                }
            }
        }
    }

    private func moveToNextDrill() {
        activeDrillIndex = (activeDrillIndex + 1) % selectedPlan.drills.count
        secondsLeft = selectedPlan.seconds
        isRunning = false
    }

    private func completeDrill() {
        completedDrills += 1
        totalMinutes += max(1, selectedPlan.seconds / 60)
        moveToNextDrill()
    }
}

struct DrillPlayer: View {
    let language: AppLanguage
    let plan: DrillPlan
    let drill: Drill
    let secondsLeft: Int
    let isRunning: Bool
    let playAction: () -> Void
    let nextAction: () -> Void
    let finishAction: () -> Void

    private var progress: Double {
        1 - Double(secondsLeft) / Double(plan.seconds)
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 18) {
            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 8) {
                    Text(plan.title(for: language).uppercased())
                        .font(.caption.weight(.black))
                        .foregroundStyle(plan.color)
                    Text(drill.name.text(for: language))
                        .font(.title2.weight(.black))
                        .foregroundStyle(.white)
                    Text(drill.summary.text(for: language))
                        .font(.subheadline)
                        .foregroundStyle(.white.opacity(0.78))
                }
                Spacer()
                ZStack {
                    Circle().stroke(.white.opacity(0.22), lineWidth: 10)
                    Circle()
                        .trim(from: 0, to: progress)
                        .stroke(plan.color, style: StrokeStyle(lineWidth: 10, lineCap: .round))
                        .rotationEffect(.degrees(-90))
                    Text(timeString)
                        .font(.headline.monospacedDigit().weight(.black))
                        .foregroundStyle(.white)
                }
                .frame(width: 86, height: 86)
            }

            HStack(spacing: 10) {
                Button(action: playAction) {
                    Label(isRunning ? language.text(.pause) : language.text(.start), systemImage: isRunning ? "pause.fill" : "play.fill")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(PrimaryButtonStyle(color: plan.color))

                Button(action: nextAction) {
                    Image(systemName: "forward.fill")
                        .frame(width: 50, height: 44)
                }
                .buttonStyle(IconButtonStyle())
                .accessibilityLabel(language.text(.next))

                Button(action: finishAction) {
                    Image(systemName: "checkmark")
                        .frame(width: 50, height: 44)
                }
                .buttonStyle(IconButtonStyle())
                .accessibilityLabel(language.text(.finishDrill))
            }
        }
        .padding(18)
        .background(Color.blazzerInk, in: RoundedRectangle(cornerRadius: 8, style: .continuous))
    }

    private var timeString: String {
        let minutes = secondsLeft / 60
        let seconds = secondsLeft % 60
        return "\(minutes):\(String(format: "%02d", seconds))"
    }
}

struct DrillInstructionCard: View {
    let language: AppLanguage
    let drill: Drill

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            DrillVisual(kind: drill.visual)
                .frame(height: 190)
                .background(Color.blazzerSurface, in: RoundedRectangle(cornerRadius: 8, style: .continuous))

            InfoBlock(title: language.text(.equipment), text: drill.equipment.text(for: language), icon: "shippingbox.fill", color: .blazzerBlue)
            InfoBlock(title: language.text(.howTo), text: drill.howTo.text(for: language), icon: "figure.walk.motion", color: .blazzerRed)
            InfoBlock(title: language.text(.coachingCues), text: drill.cues.text(for: language), icon: "scope", color: .blazzerOrange)
            InfoBlock(title: language.text(.commonMistake), text: drill.mistake.text(for: language), icon: "exclamationmark.triangle.fill", color: .blazzerBlue)
        }
        .padding(16)
        .background(.white, in: RoundedRectangle(cornerRadius: 8, style: .continuous))
    }
}

struct InfoBlock: View {
    let title: String
    let text: String
    let icon: String
    let color: Color

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: icon)
                .foregroundStyle(.white)
                .frame(width: 34, height: 34)
                .background(color, in: RoundedRectangle(cornerRadius: 8))
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.subheadline.weight(.black))
                    .foregroundStyle(Color.blazzerInk)
                Text(text)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
    }
}

struct DrillQueue: View {
    let language: AppLanguage
    let plan: DrillPlan
    @Binding var activeDrillIndex: Int
    @Binding var secondsLeft: Int
    @Binding var isRunning: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(language.text(.nextBest))
                .font(.headline.weight(.bold))
                .foregroundStyle(Color.blazzerInk)
            ForEach(Array(plan.drills.enumerated()), id: \.element.id) { index, drill in
                Button {
                    activeDrillIndex = index
                    secondsLeft = plan.seconds
                    isRunning = false
                } label: {
                    HStack(spacing: 12) {
                        Image(systemName: drill.icon)
                            .foregroundStyle(index == activeDrillIndex ? .white : plan.color)
                            .frame(width: 34, height: 34)
                            .background(index == activeDrillIndex ? plan.color : plan.color.opacity(0.12), in: RoundedRectangle(cornerRadius: 8))
                        VStack(alignment: .leading, spacing: 3) {
                            Text(drill.name.text(for: language))
                                .font(.subheadline.weight(.bold))
                                .foregroundStyle(Color.blazzerInk)
                            Text(drill.summary.text(for: language))
                                .font(.caption)
                                .foregroundStyle(.secondary)
                                .lineLimit(2)
                        }
                        Spacer()
                    }
                    .padding(12)
                    .background(.white, in: RoundedRectangle(cornerRadius: 8, style: .continuous))
                }
                .buttonStyle(.plain)
            }
        }
    }
}

struct ReactionGameView: View {
    let language: AppLanguage
    @AppStorage("reactionHighScore") private var highScore = 0
    @State private var target = Int.random(in: 0..<9)
    @State private var score = 0
    @State private var lives = 3
    @State private var totalTime = 30
    @State private var targetTime = 18
    @State private var isPlaying = false
    @State private var message = ""
    private let timer = Timer.publish(every: 0.1, on: .main, in: .common).autoconnect()

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text(language.text(.reactionGame))
                        .font(.headline.weight(.bold))
                        .foregroundStyle(Color.blazzerInk)
                    Text(language.text(.reactionGoal))
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                }
                Spacer()
                Text(language.shortName)
                    .font(.caption.weight(.black))
                    .padding(.horizontal, 9)
                    .padding(.vertical, 6)
                    .background(Color.blazzerBlue, in: Capsule())
                    .foregroundStyle(.white)
            }

            HStack(spacing: 10) {
                GameStat(title: language.text(.score), value: "\(score)", color: .blazzerRed)
                GameStat(title: language.text(.best), value: "\(highScore)", color: .blazzerBlue)
                GameStat(title: language.text(.lives), value: "\(lives)", color: .blazzerOrange)
                GameStat(title: language.text(.time), value: "\(totalTime)", color: .blazzerBlue)
            }

            LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 10), count: 3), spacing: 10) {
                ForEach(0..<9) { index in
                    Button {
                        tap(index)
                    } label: {
                        ZStack {
                            RoundedRectangle(cornerRadius: 8, style: .continuous)
                                .fill(tileColor(for: index))
                            Image(systemName: index == target && isPlaying ? "target" : "circle.dashed")
                                .font(.title2.weight(.bold))
                                .foregroundStyle(.white)
                        }
                        .aspectRatio(1.2, contentMode: .fit)
                    }
                    .buttonStyle(.plain)
                    .disabled(!isPlaying)
                }
            }

            HStack {
                Text(message.isEmpty ? language.text(.tapTarget) : message)
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(Color.blazzerInk)
                Spacer()
                Button {
                    resetGame()
                } label: {
                    Label(language.text(.newGame), systemImage: "arrow.counterclockwise")
                }
                .buttonStyle(PrimaryButtonStyle(color: .blazzerRed))
                .frame(width: 170)
            }
        }
        .padding(16)
        .background(.white, in: RoundedRectangle(cornerRadius: 8, style: .continuous))
        .onAppear {
            if message.isEmpty { message = language.text(.tapTarget) }
        }
        .onChange(of: language.rawValue) { _ in
            message = isPlaying ? language.text(.tapTarget) : message
        }
        .onReceive(timer) { _ in
            guard isPlaying else { return }
            guard totalTime > 0, lives > 0 else {
                endGame()
                return
            }
            targetTime -= 1
            if targetTime <= 0 {
                loseLife()
            }
            if targetTime % 10 == 0 {
                totalTime -= 1
            }
        }
    }

    private func tileColor(for index: Int) -> Color {
        guard isPlaying else { return Color.blazzerBlue.opacity(0.45) }
        return index == target ? .blazzerRed : .blazzerBlue
    }

    private func tap(_ index: Int) {
        guard isPlaying else { return }
        if index == target {
            score += 1
            target = Int.random(in: 0..<9)
            targetTime = max(7, 18 - score / 3)
            message = language.text(.tapTarget)
        } else {
            loseLife()
        }
    }

    private func loseLife() {
        lives -= 1
        message = language.text(.miss)
        target = Int.random(in: 0..<9)
        targetTime = max(7, 18 - score / 3)
        if lives <= 0 {
            endGame()
        }
    }

    private func resetGame() {
        score = 0
        lives = 3
        totalTime = 30
        targetTime = 18
        target = Int.random(in: 0..<9)
        isPlaying = true
        message = language.text(.tapTarget)
    }

    private func endGame() {
        isPlaying = false
        highScore = max(highScore, score)
        message = "\(language.text(.gameOver)): \(score)"
    }
}

struct GameStat: View {
    let title: String
    let value: String
    let color: Color

    var body: some View {
        VStack(spacing: 2) {
            Text(value)
                .font(.headline.monospacedDigit().weight(.black))
                .foregroundStyle(color)
            Text(title)
                .font(.caption2.weight(.semibold))
                .foregroundStyle(.secondary)
                .lineLimit(1)
                .minimumScaleFactor(0.7)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 9)
        .background(Color.blazzerSurface, in: RoundedRectangle(cornerRadius: 8, style: .continuous))
    }
}

struct OrigenView: View {
    let language: AppLanguage

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    SectionIntro(title: language.text(.origenTitle), subtitle: language.text(.origenIntro), icon: "book.closed.fill", color: .blazzerBlue)

                    ForEach(OriginChapter.chapters(for: language)) { chapter in
                        OriginChapterCard(chapter: chapter)
                    }
                }
                .padding(18)
            }
            .background(Color.blazzerSurface)
            .navigationTitle(language.text(.origenTitle))
        }
    }
}

struct OriginChapterCard: View {
    let chapter: OriginChapter

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack(alignment: .top, spacing: 12) {
                Image(systemName: chapter.icon)
                    .foregroundStyle(.white)
                    .frame(width: 42, height: 42)
                    .background(chapter.color, in: RoundedRectangle(cornerRadius: 8))
                VStack(alignment: .leading, spacing: 5) {
                    Text(chapter.title)
                        .font(.title3.weight(.black))
                        .foregroundStyle(Color.blazzerInk)
                    Text(chapter.subtitle)
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(chapter.color)
                }
            }
            OriginVisual(kind: chapter.visual, color: chapter.color)
                .frame(height: 150)
                .background(Color.blazzerSurface, in: RoundedRectangle(cornerRadius: 8, style: .continuous))
            Text(chapter.body)
                .font(.body)
                .foregroundStyle(Color.blazzerInk.opacity(0.82))
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(16)
        .background(.white, in: RoundedRectangle(cornerRadius: 8, style: .continuous))
    }
}

struct RulesView: View {
    let language: AppLanguage

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    SectionIntro(title: language.text(.rulesTitle), subtitle: language.text(.rulesIntro), icon: "whistle.fill", color: .blazzerRed)

                    FullFieldRule(language: language)

                    ForEach(RuleChapter.chapters(for: language)) { chapter in
                        RuleChapterCard(language: language, chapter: chapter)
                    }
                }
                .padding(18)
            }
            .background(Color.blazzerSurface)
            .navigationTitle(language.text(.rulesTitle))
        }
    }
}

struct SectionIntro: View {
    let title: String
    let subtitle: String
    let icon: String
    let color: Color

    var body: some View {
        HStack(alignment: .top, spacing: 14) {
            Image(systemName: icon)
                .font(.title3.weight(.bold))
                .foregroundStyle(.white)
                .frame(width: 46, height: 46)
                .background(color, in: RoundedRectangle(cornerRadius: 8))
            VStack(alignment: .leading, spacing: 6) {
                Text(title)
                    .font(.title2.weight(.black))
                    .foregroundStyle(Color.blazzerInk)
                Text(subtitle)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
        .padding(16)
        .background(.white, in: RoundedRectangle(cornerRadius: 8, style: .continuous))
    }
}

struct FullFieldRule: View {
    let language: AppLanguage

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(ruleFieldTitle(for: language))
                .font(.headline.weight(.bold))
                .foregroundStyle(Color.blazzerInk)
            FieldDiagram()
                .frame(height: 190)
                .padding(10)
                .background(Color.blazzerBlue, in: RoundedRectangle(cornerRadius: 8, style: .continuous))
            Text(ruleFieldBody(for: language))
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .padding(16)
        .background(.white, in: RoundedRectangle(cornerRadius: 8, style: .continuous))
    }

    private func ruleFieldTitle(for language: AppLanguage) -> String {
        switch language {
        case .english: "Field idea: paliwe and tripalwe"
        case .portuguese: "Ideia do campo: paliwe e tripalwe"
        case .spanish: "Idea de cancha: paliwe y tripalwe"
        case .french: "Terrain: paliwe et tripalwe"
        }
    }

    private func ruleFieldBody(for language: AppLanguage) -> String {
        switch language {
        case .english: "Traditional descriptions present a long field, a center hole for starting play, and end lines used as the scoring exits. For home training, mark two end lines and one center start point."
        case .portuguese: "Descrições tradicionais falam de um campo comprido, um buraco central para iniciar e linhas de fundo como saídas de pontuação. Em casa, marque duas linhas finais e um ponto central."
        case .spanish: "Las descripciones tradicionales hablan de una cancha larga, un hoyo central para iniciar y líneas de fondo como salidas de puntuación. En casa, marca dos líneas finales y un punto central."
        case .french: "Les descriptions traditionnelles parlent d'un terrain long, d'un trou central pour commencer et de lignes de fond comme sorties de score. À la maison, marque deux lignes et un centre."
        }
    }
}

struct RuleChapterCard: View {
    let language: AppLanguage
    let chapter: RuleChapter

    var body: some View {
        VStack(alignment: .leading, spacing: 13) {
            HStack(spacing: 12) {
                Image(systemName: chapter.icon)
                    .foregroundStyle(.white)
                    .frame(width: 40, height: 40)
                    .background(chapter.color, in: RoundedRectangle(cornerRadius: 8))
                Text(chapter.title)
                    .font(.headline.weight(.black))
                    .foregroundStyle(Color.blazzerInk)
            }
            RuleVisual(kind: chapter.visual, color: chapter.color)
                .frame(height: 132)
                .background(Color.blazzerSurface, in: RoundedRectangle(cornerRadius: 8, style: .continuous))
            Text(chapter.body)
                .font(.subheadline)
                .foregroundStyle(Color.blazzerInk.opacity(0.82))
                .fixedSize(horizontal: false, vertical: true)
            VStack(alignment: .leading, spacing: 7) {
                Text(language.text(.examples))
                    .font(.caption.weight(.black))
                    .foregroundStyle(chapter.color)
                ForEach(chapter.examples, id: \.self) { example in
                    Label(example, systemImage: "checkmark.circle.fill")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }
        }
        .padding(16)
        .background(.white, in: RoundedRectangle(cornerRadius: 8, style: .continuous))
    }
}

struct MatchLogView: View {
    let language: AppLanguage
    @Binding var matchLogs: [MatchLog]
    @State private var teamA = "Red"
    @State private var teamB = "Blue"
    @State private var scoreA = 3
    @State private var scoreB = 2
    @State private var focus = "clean passing"

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    ScoreComposer(language: language, teamA: $teamA, teamB: $teamB, scoreA: $scoreA, scoreB: $scoreB, focus: $focus) {
                        matchLogs.insert(MatchLog(teamA: teamA, teamB: teamB, scoreA: scoreA, scoreB: scoreB, focus: focus), at: 0)
                    }

                    HStack(spacing: 10) {
                        SummaryTile(title: language.text(.matches), value: "\(matchLogs.count)", color: .blazzerRed)
                        SummaryTile(title: language.text(.goals), value: "\(matchLogs.map { $0.scoreA + $0.scoreB }.reduce(0, +))", color: .blazzerBlue)
                    }

                    ForEach(matchLogs) { log in
                        MatchRow(log: log)
                    }
                }
                .padding(18)
            }
            .background(Color.blazzerSurface)
            .navigationTitle(language.text(.matchStats))
        }
    }
}

struct ScoreComposer: View {
    let language: AppLanguage
    @Binding var teamA: String
    @Binding var teamB: String
    @Binding var scoreA: Int
    @Binding var scoreB: Int
    @Binding var focus: String
    let addAction: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(language.text(.logMatch))
                .font(.headline.weight(.bold))
            HStack {
                TextField(language.text(.teamA), text: $teamA)
                Stepper("\(scoreA)", value: $scoreA, in: 0...30)
                    .frame(width: 96)
            }
            HStack {
                TextField(language.text(.teamB), text: $teamB)
                Stepper("\(scoreB)", value: $scoreB, in: 0...30)
                    .frame(width: 96)
            }
            TextField(language.text(.focus), text: $focus)
            Button(action: addAction) {
                Label(language.text(.addMatch), systemImage: "plus.circle.fill")
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(PrimaryButtonStyle(color: .blazzerRed))
        }
        .textFieldStyle(.roundedBorder)
        .padding(16)
        .background(.white, in: RoundedRectangle(cornerRadius: 8, style: .continuous))
    }
}

struct SummaryTile: View {
    let title: String
    let value: String
    let color: Color

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(value)
                .font(.largeTitle.weight(.black))
                .foregroundStyle(color)
            Text(title)
                .font(.caption.weight(.bold))
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(16)
        .background(.white, in: RoundedRectangle(cornerRadius: 8, style: .continuous))
    }
}

struct MatchRow: View {
    let log: MatchLog

    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 5) {
                Text("\(log.teamA) vs \(log.teamB)")
                    .font(.headline.weight(.bold))
                    .foregroundStyle(Color.blazzerInk)
                Text(log.focus)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            Spacer()
            Text("\(log.scoreA)-\(log.scoreB)")
                .font(.title3.monospacedDigit().weight(.black))
                .foregroundStyle(.white)
                .padding(.horizontal, 12)
                .padding(.vertical, 8)
                .background(Color.blazzerBlue, in: RoundedRectangle(cornerRadius: 8, style: .continuous))
        }
        .padding(14)
        .background(.white, in: RoundedRectangle(cornerRadius: 8, style: .continuous))
    }
}

struct DrillVisual: View {
    let kind: DrillVisualKind

    var body: some View {
        GeometryReader { proxy in
            let size = proxy.size
            ZStack {
                RoundedRectangle(cornerRadius: 8).fill(Color.white)
                Path { path in
                    path.move(to: CGPoint(x: 18, y: size.height * 0.75))
                    path.addLine(to: CGPoint(x: size.width - 18, y: size.height * 0.75))
                }
                .stroke(Color.blazzerBlue.opacity(0.18), lineWidth: 2)

                switch kind {
                case .lowTaps:
                    visualLowTaps(size: size)
                case .gatePull:
                    visualGatePull(size: size)
                case .circleGuard:
                    visualCircleGuard(size: size)
                case .stance:
                    visualStance(size: size)
                case .shuffle:
                    visualShuffle(size: size)
                case .callGo:
                    visualCallGo(size: size)
                }
            }
        }
    }

    private func player(at point: CGPoint, color: Color = .blazzerBlue) -> some View {
        ZStack {
            Circle().fill(color).frame(width: 26, height: 26).offset(y: -42)
            Capsule().fill(color).frame(width: 18, height: 56)
            Path { path in
                path.move(to: CGPoint(x: -22, y: 30))
                path.addLine(to: CGPoint(x: 0, y: 0))
                path.addLine(to: CGPoint(x: 22, y: 30))
            }
            .stroke(color, style: StrokeStyle(lineWidth: 7, lineCap: .round, lineJoin: .round))
        }
        .position(point)
    }

    private func stick(from start: CGPoint, to end: CGPoint) -> some View {
        Path { path in
            path.move(to: start)
            path.addLine(to: end)
        }
        .stroke(Color.blazzerRed, style: StrokeStyle(lineWidth: 6, lineCap: .round))
    }

    private func ball(at point: CGPoint) -> some View {
        Circle().fill(Color.blazzerOrange).frame(width: 18, height: 18).position(point)
    }

    private func visualLowTaps(size: CGSize) -> some View {
        ZStack {
            player(at: CGPoint(x: size.width * 0.5, y: size.height * 0.52))
            stick(from: CGPoint(x: size.width * 0.48, y: size.height * 0.50), to: CGPoint(x: size.width * 0.34, y: size.height * 0.77))
            stick(from: CGPoint(x: size.width * 0.52, y: size.height * 0.50), to: CGPoint(x: size.width * 0.66, y: size.height * 0.77))
            ball(at: CGPoint(x: size.width * 0.50, y: size.height * 0.78))
            ArrowLine(start: CGPoint(x: size.width * 0.36, y: size.height * 0.86), end: CGPoint(x: size.width * 0.64, y: size.height * 0.86), color: .blazzerRed)
        }
    }

    private func visualGatePull(size: CGSize) -> some View {
        ZStack {
            player(at: CGPoint(x: size.width * 0.5, y: size.height * 0.50))
            stick(from: CGPoint(x: size.width * 0.50, y: size.height * 0.50), to: CGPoint(x: size.width * 0.50, y: size.height * 0.82))
            RoundedRectangle(cornerRadius: 6).stroke(Color.blazzerBlue, lineWidth: 4).frame(width: 42, height: 16).position(x: size.width * 0.34, y: size.height * 0.80)
            RoundedRectangle(cornerRadius: 6).stroke(Color.blazzerBlue, lineWidth: 4).frame(width: 42, height: 16).position(x: size.width * 0.66, y: size.height * 0.80)
            ball(at: CGPoint(x: size.width * 0.50, y: size.height * 0.80))
            ArrowLine(start: CGPoint(x: size.width * 0.50, y: size.height * 0.88), end: CGPoint(x: size.width * 0.50, y: size.height * 0.62), color: .blazzerRed)
        }
    }

    private func visualCircleGuard(size: CGSize) -> some View {
        ZStack {
            Circle().stroke(Color.blazzerRed, style: StrokeStyle(lineWidth: 4, dash: [8, 6])).frame(width: 118, height: 118).position(x: size.width * 0.5, y: size.height * 0.62)
            player(at: CGPoint(x: size.width * 0.5, y: size.height * 0.48))
            stick(from: CGPoint(x: size.width * 0.50, y: size.height * 0.50), to: CGPoint(x: size.width * 0.62, y: size.height * 0.78))
            ball(at: CGPoint(x: size.width * 0.50, y: size.height * 0.66))
        }
    }

    private func visualStance(size: CGSize) -> some View {
        ZStack {
            player(at: CGPoint(x: size.width * 0.5, y: size.height * 0.54), color: .blazzerRed)
            Circle().stroke(Color.blazzerBlue, lineWidth: 4).frame(width: 48, height: 48).position(x: size.width * 0.5, y: size.height * 0.77)
            Circle().fill(Color.blazzerBlue).frame(width: 10, height: 10).position(x: size.width * 0.38, y: size.height * 0.86)
            Circle().fill(Color.blazzerBlue).frame(width: 10, height: 10).position(x: size.width * 0.62, y: size.height * 0.86)
        }
    }

    private func visualShuffle(size: CGSize) -> some View {
        ZStack {
            player(at: CGPoint(x: size.width * 0.34, y: size.height * 0.54))
            player(at: CGPoint(x: size.width * 0.66, y: size.height * 0.54), color: .blazzerRed.opacity(0.72))
            ArrowLine(start: CGPoint(x: size.width * 0.36, y: size.height * 0.82), end: CGPoint(x: size.width * 0.64, y: size.height * 0.82), color: .blazzerOrange)
            ArrowLine(start: CGPoint(x: size.width * 0.64, y: size.height * 0.89), end: CGPoint(x: size.width * 0.36, y: size.height * 0.89), color: .blazzerBlue)
        }
    }

    private func visualCallGo(size: CGSize) -> some View {
        ZStack {
            player(at: CGPoint(x: size.width * 0.50, y: size.height * 0.54))
            ForEach(0..<4) { index in
                let angle = Double(index) * .pi / 2
                let point = CGPoint(x: size.width * 0.5 + cos(angle) * 92, y: size.height * 0.62 + sin(angle) * 52)
                Circle().fill(index == 1 ? Color.blazzerRed : Color.blazzerBlue.opacity(0.28)).frame(width: 28, height: 28).position(point)
            }
            Image(systemName: "bolt.fill").foregroundStyle(Color.blazzerOrange).font(.title).position(x: size.width * 0.5, y: size.height * 0.20)
        }
    }
}

struct ArrowLine: View {
    let start: CGPoint
    let end: CGPoint
    let color: Color

    var body: some View {
        Path { path in
            path.move(to: start)
            path.addLine(to: end)
        }
        .stroke(color, style: StrokeStyle(lineWidth: 4, lineCap: .round))
        .overlay {
            Image(systemName: "arrowtriangle.right.fill")
                .foregroundStyle(color)
                .rotationEffect(.radians(atan2(end.y - start.y, end.x - start.x)))
                .position(end)
        }
    }
}

struct OriginVisual: View {
    let kind: OriginVisualKind
    let color: Color

    var body: some View {
        GeometryReader { proxy in
            let size = proxy.size
            ZStack {
                switch kind {
                case .community:
                    ForEach(0..<8) { index in
                        let angle = Double(index) * .pi / 4
                        Circle()
                            .fill(index.isMultiple(of: 2) ? color : Color.blazzerBlue)
                            .frame(width: 28, height: 28)
                            .position(x: size.width * 0.5 + cos(angle) * 96, y: size.height * 0.5 + sin(angle) * 46)
                    }
                    Circle().stroke(Color.blazzerRed, lineWidth: 4).frame(width: 72, height: 72).position(x: size.width * 0.5, y: size.height * 0.5)
                case .field:
                    FieldDiagram()
                        .padding(16)
                case .implements:
                    StickBadge().frame(width: 110, height: 110).position(x: size.width * 0.35, y: size.height * 0.5)
                    Circle().fill(Color.blazzerOrange).frame(width: 42, height: 42).position(x: size.width * 0.68, y: size.height * 0.54)
                case .memory:
                    MiniTimeline().padding(22)
                case .today:
                    HStack(spacing: 12) {
                        ForEach(["figure.field.hockey", "book.closed.fill", "person.3.fill"], id: \.self) { icon in
                            Image(systemName: icon)
                                .font(.title2.weight(.bold))
                                .foregroundStyle(.white)
                                .frame(width: 58, height: 58)
                                .background(color, in: RoundedRectangle(cornerRadius: 8))
                        }
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                }
            }
        }
    }
}

struct RuleVisual: View {
    let kind: RuleVisualKind
    let color: Color

    var body: some View {
        GeometryReader { proxy in
            let size = proxy.size
            ZStack {
                switch kind {
                case .start:
                    FieldDiagram()
                        .padding(12)
                    Circle().fill(Color.blazzerOrange).frame(width: 18, height: 18).position(x: size.width * 0.5, y: size.height * 0.5)
                case .score:
                    FieldDiagram()
                        .padding(12)
                    ArrowLine(start: CGPoint(x: size.width * 0.5, y: size.height * 0.5), end: CGPoint(x: size.width * 0.88, y: size.height * 0.5), color: .blazzerRed)
                case .teams:
                    ForEach(0..<5) { index in
                        Circle().fill(Color.blazzerRed).frame(width: 18, height: 18).position(x: size.width * 0.28, y: 24 + CGFloat(index) * 22)
                        Circle().fill(Color.blazzerBlue).frame(width: 18, height: 18).position(x: size.width * 0.72, y: 24 + CGFloat(index) * 22)
                    }
                case .safety:
                    Image(systemName: "shield.fill")
                        .font(.system(size: 74, weight: .black))
                        .foregroundStyle(color)
                        .position(x: size.width * 0.5, y: size.height * 0.5)
                    Path { path in
                        path.move(to: CGPoint(x: size.width * 0.30, y: size.height * 0.72))
                        path.addLine(to: CGPoint(x: size.width * 0.70, y: size.height * 0.28))
                    }
                    .stroke(Color.blazzerRed, style: StrokeStyle(lineWidth: 7, lineCap: .round))
                case .adapted:
                    DrillVisual(kind: .gatePull)
                        .padding(8)
                }
            }
        }
    }
}

struct FieldDiagram: View {
    var body: some View {
        GeometryReader { proxy in
            let size = proxy.size
            ZStack {
                RoundedRectangle(cornerRadius: 8)
                    .stroke(.white.opacity(0.82), lineWidth: 3)
                Path { path in
                    path.move(to: CGPoint(x: size.width * 0.5, y: 0))
                    path.addLine(to: CGPoint(x: size.width * 0.5, y: size.height))
                    path.move(to: CGPoint(x: size.width * 0.12, y: 0))
                    path.addLine(to: CGPoint(x: size.width * 0.12, y: size.height))
                    path.move(to: CGPoint(x: size.width * 0.88, y: 0))
                    path.addLine(to: CGPoint(x: size.width * 0.88, y: size.height))
                }
                .stroke(.white.opacity(0.75), style: StrokeStyle(lineWidth: 2, dash: [7, 6]))
                Circle().stroke(.white.opacity(0.9), lineWidth: 2).frame(width: 42, height: 42).position(x: size.width * 0.5, y: size.height * 0.5)
                Circle().fill(Color.blazzerOrange).frame(width: 12, height: 12).position(x: size.width * 0.5, y: size.height * 0.5)
            }
        }
    }
}

struct MiniTimeline: View {
    var body: some View {
        GeometryReader { proxy in
            let size = proxy.size
            ZStack {
                Path { path in
                    path.move(to: CGPoint(x: 20, y: size.height * 0.5))
                    path.addLine(to: CGPoint(x: size.width - 20, y: size.height * 0.5))
                }
                .stroke(.white.opacity(0.65), style: StrokeStyle(lineWidth: 3, lineCap: .round))
                ForEach(0..<4) { index in
                    Circle()
                        .fill(index == 0 ? Color.blazzerOrange : .white)
                        .frame(width: 18, height: 18)
                        .position(x: 20 + CGFloat(index) * ((size.width - 40) / 3), y: size.height * 0.5)
                }
            }
        }
    }
}

struct PrimaryButtonStyle: ButtonStyle {
    let color: Color

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.headline.weight(.bold))
            .foregroundStyle(.white)
            .padding(.vertical, 12)
            .background(color.opacity(configuration.isPressed ? 0.72 : 1), in: RoundedRectangle(cornerRadius: 8, style: .continuous))
    }
}

struct IconButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.headline.weight(.bold))
            .foregroundStyle(Color.blazzerInk)
            .background(.white.opacity(configuration.isPressed ? 0.70 : 1), in: RoundedRectangle(cornerRadius: 8, style: .continuous))
    }
}

struct StickBadge: View {
    var body: some View {
        ZStack {
            Circle().fill(Color.blazzerBlue)
            Circle().stroke(.white.opacity(0.35), lineWidth: 2).padding(16)
            Capsule()
                .fill(.white)
                .frame(width: 18, height: 104)
                .rotationEffect(.degrees(52))
            Circle()
                .fill(Color.blazzerRed)
                .frame(width: 22, height: 22)
                .offset(x: 18, y: 18)
        }
        .shadow(color: .black.opacity(0.22), radius: 16, y: 8)
    }
}

struct AngularFieldLines: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: rect.minX, y: rect.maxY * 0.85))
        path.addLine(to: CGPoint(x: rect.maxX * 0.55, y: rect.maxY * 0.45))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY * 0.60))
        path.move(to: CGPoint(x: rect.minX + 20, y: rect.minY + 45))
        path.addLine(to: CGPoint(x: rect.maxX * 0.72, y: rect.minY + 20))
        path.move(to: CGPoint(x: rect.maxX * 0.15, y: rect.maxY))
        path.addLine(to: CGPoint(x: rect.maxX * 0.92, y: rect.minY))
        return path
    }
}

struct LocalizedCopy: Hashable {
    let en: String
    let pt: String
    let es: String
    let fr: String

    func text(for language: AppLanguage) -> String {
        switch language {
        case .english: en
        case .portuguese: pt
        case .spanish: es
        case .french: fr
        }
    }
}

struct HomePlanStep: Identifiable {
    let id = UUID()
    let title: String
    let detail: String
    let icon: String
    let color: Color

    static func steps(for language: AppLanguage) -> [HomePlanStep] {
        switch language {
        case .english:
            return [
                HomePlanStep(title: "2 min stance check", detail: "Set knees, spine, and low stick line.", icon: "figure.strengthtraining.traditional", color: .blazzerBlue),
                HomePlanStep(title: "6 min stick flow", detail: "Low taps, gate pull, circle guard.", icon: "figure.field.hockey", color: .blazzerRed),
                HomePlanStep(title: "4 min reaction", detail: "Finish with the timed gate game.", icon: "bolt.fill", color: .blazzerOrange)
            ]
        case .portuguese:
            return [
                HomePlanStep(title: "2 min postura", detail: "Ajuste joelhos, coluna e linha baixa do bastão.", icon: "figure.strengthtraining.traditional", color: .blazzerBlue),
                HomePlanStep(title: "6 min stick flow", detail: "Toques baixos, puxada no portão, círculo.", icon: "figure.field.hockey", color: .blazzerRed),
                HomePlanStep(title: "4 min reação", detail: "Finalize com o jogo cronometrado.", icon: "bolt.fill", color: .blazzerOrange)
            ]
        case .spanish:
            return [
                HomePlanStep(title: "2 min postura", detail: "Ajusta rodillas, columna y línea baja del bastón.", icon: "figure.strengthtraining.traditional", color: .blazzerBlue),
                HomePlanStep(title: "6 min stick flow", detail: "Toques bajos, arrastre por puerta, círculo.", icon: "figure.field.hockey", color: .blazzerRed),
                HomePlanStep(title: "4 min reacción", detail: "Cierra con el juego cronometrado.", icon: "bolt.fill", color: .blazzerOrange)
            ]
        case .french:
            return [
                HomePlanStep(title: "2 min posture", detail: "Place genoux, colonne et bâton bas.", icon: "figure.strengthtraining.traditional", color: .blazzerBlue),
                HomePlanStep(title: "6 min stick flow", detail: "Touches basses, porte, cercle.", icon: "figure.field.hockey", color: .blazzerRed),
                HomePlanStep(title: "4 min réaction", detail: "Termine avec le jeu chronométré.", icon: "bolt.fill", color: .blazzerOrange)
            ]
        }
    }
}

struct Drill: Identifiable, Hashable {
    let id = UUID()
    let name: LocalizedCopy
    let summary: LocalizedCopy
    let equipment: LocalizedCopy
    let howTo: LocalizedCopy
    let cues: LocalizedCopy
    let mistake: LocalizedCopy
    let icon: String
    let visual: DrillVisualKind
}

enum DrillVisualKind: Hashable {
    case lowTaps
    case gatePull
    case circleGuard
    case stance
    case shuffle
    case callGo
}

enum DrillPlan: String, CaseIterable, Identifiable {
    case stickFlow
    case footwork

    var id: String { rawValue }

    func title(for language: AppLanguage) -> String {
        switch self {
        case .stickFlow: "Stick Flow"
        case .footwork:
            switch language {
            case .english: "Footwork"
            case .portuguese: "Pés"
            case .spanish: "Pies"
            case .french: "Appuis"
            }
        }
    }

    var seconds: Int {
        switch self {
        case .stickFlow: 45
        case .footwork: 35
        }
    }

    var color: Color {
        switch self {
        case .stickFlow: .blazzerRed
        case .footwork: .blazzerOrange
        }
    }

    var drills: [Drill] {
        switch self {
        case .stickFlow:
            return [
                Drill(
                    name: LocalizedCopy(en: "Low cradle taps", pt: "Toques baixos", es: "Toques bajos", fr: "Touches basses"),
                    summary: LocalizedCopy(en: "Move the stick head left and right without lifting posture.", pt: "Mova a ponta do bastão para os lados sem subir a postura.", es: "Mueve la punta del bastón a los lados sin subir la postura.", fr: "Déplace la tête du bâton sans relever la posture."),
                    equipment: LocalizedCopy(en: "Stick, broom handle, soft ball, or rolled socks.", pt: "Bastão, cabo de vassoura, bola macia ou meias.", es: "Bastón, palo de escoba, pelota blanda o calcetines.", fr: "Bâton, manche à balai, balle souple ou chaussettes."),
                    howTo: LocalizedCopy(en: "Place the ball in front of your lead foot. Tap it gently left-right for 20 touches, then reset your stance.", pt: "Coloque a bola à frente do pé guia. Toque leve esquerda-direita por 20 contatos e reinicie a postura.", es: "Coloca la bola frente al pie guía. Toca suave izquierda-derecha 20 veces y reinicia la postura.", fr: "Place la balle devant le pied avant. Touche doucement gauche-droite 20 fois puis replace-toi."),
                    cues: LocalizedCopy(en: "Soft knees, quiet shoulders, stick low, eyes up every third touch.", pt: "Joelhos soltos, ombros calmos, bastão baixo, olhar acima a cada três toques.", es: "Rodillas blandas, hombros quietos, bastón bajo, mirada arriba cada tres toques.", fr: "Genoux souples, épaules calmes, bâton bas, regard levé tous les trois contacts."),
                    mistake: LocalizedCopy(en: "Do not slap the ball. The goal is control, not power.", pt: "Não bata forte. O objetivo é controle, não potência.", es: "No golpees fuerte. El objetivo es control, no potencia.", fr: "Ne frappe pas fort. Le but est le contrôle, pas la puissance."),
                    icon: "arrow.left.and.right",
                    visual: .lowTaps
                ),
                Drill(
                    name: LocalizedCopy(en: "Gate pull", pt: "Puxada no portão", es: "Arrastre por puerta", fr: "Tirer par la porte"),
                    summary: LocalizedCopy(en: "Pull the ball through a narrow gate made from shoes.", pt: "Puxe a bola por uma porta feita com tênis.", es: "Arrastra la bola por una puerta hecha con zapatillas.", fr: "Tire la balle dans une porte faite avec des chaussures."),
                    equipment: LocalizedCopy(en: "Two shoes, soft ball, stick or broom.", pt: "Dois tênis, bola macia, bastão ou vassoura.", es: "Dos zapatillas, pelota blanda, bastón o escoba.", fr: "Deux chaussures, balle souple, bâton ou balai."),
                    howTo: LocalizedCopy(en: "Set two shoes one stick-head apart. Pull the ball toward your body through the gate, then push it back.", pt: "Coloque dois tênis com espaço de uma ponta de bastão. Puxe a bola até o corpo e empurre de volta.", es: "Pon dos zapatillas con espacio de una punta de bastón. Tira la bola hacia el cuerpo y empuja de vuelta.", fr: "Place deux chaussures espacées d'une tête de bâton. Tire la balle vers toi puis repousse-la."),
                    cues: LocalizedCopy(en: "Hands relaxed, bottom hand guides, feet stay active.", pt: "Mãos relaxadas, mão baixa guia, pés ativos.", es: "Manos relajadas, mano baja guía, pies activos.", fr: "Mains détendues, main basse guide, pieds actifs."),
                    mistake: LocalizedCopy(en: "Avoid bending only from the back; lower through hips and knees.", pt: "Evite curvar só as costas; desça com quadril e joelhos.", es: "Evita doblar solo la espalda; baja con cadera y rodillas.", fr: "Évite de plier seulement le dos; descends avec hanches et genoux."),
                    icon: "rectangle.split.3x1",
                    visual: .gatePull
                ),
                Drill(
                    name: LocalizedCopy(en: "Circle guard", pt: "Guarda circular", es: "Guardia circular", fr: "Garde circulaire"),
                    summary: LocalizedCopy(en: "Circle the ball and return to ready stance.", pt: "Circule a bola e volte à postura pronta.", es: "Rodea la bola y vuelve a la postura lista.", fr: "Contourne la balle et reviens en posture prête."),
                    equipment: LocalizedCopy(en: "Soft ball or marker and a stick.", pt: "Bola macia ou marcador e bastão.", es: "Pelota blanda o marcador y bastón.", fr: "Balle souple ou repère et bâton."),
                    howTo: LocalizedCopy(en: "Draw a small circle around the ball with the stick head. Switch direction after each full circle.", pt: "Desenhe um círculo pequeno ao redor da bola. Troque o sentido a cada volta.", es: "Dibuja un círculo pequeño alrededor de la bola. Cambia dirección en cada vuelta.", fr: "Trace un petit cercle autour de la balle. Change de sens à chaque tour."),
                    cues: LocalizedCopy(en: "Keep the ball central. Your feet orbit, your head stays level.", pt: "Mantenha a bola central. Os pés orbitam, a cabeça fica estável.", es: "Mantén la bola centrada. Los pies orbitan, la cabeza queda estable.", fr: "Garde la balle au centre. Les pieds tournent, la tête reste stable."),
                    mistake: LocalizedCopy(en: "Do not cross feet when the circle gets tight.", pt: "Não cruze os pés quando o círculo apertar.", es: "No cruces los pies cuando el círculo se cierre.", fr: "Ne croise pas les pieds quand le cercle se resserre."),
                    icon: "circle",
                    visual: .circleGuard
                )
            ]
        case .footwork:
            return [
                Drill(
                    name: LocalizedCopy(en: "Tripod stance", pt: "Postura tripé", es: "Postura trípode", fr: "Posture trépied"),
                    summary: LocalizedCopy(en: "Build a stable base before any stick action.", pt: "Construa uma base estável antes do bastão.", es: "Construye una base estable antes del bastón.", fr: "Construis une base stable avant le bâton."),
                    equipment: LocalizedCopy(en: "No equipment.", pt: "Sem equipamento.", es: "Sin equipo.", fr: "Sans matériel."),
                    howTo: LocalizedCopy(en: "Step into a low stance, touch the floor with the stick or hand, then recover tall without losing balance.", pt: "Entre em postura baixa, toque o chão com bastão ou mão e recupere sem perder equilíbrio.", es: "Entra en postura baja, toca el suelo con bastón o mano y recupera sin perder equilibrio.", fr: "Passe en posture basse, touche le sol avec bâton ou main puis remonte sans perdre l'équilibre."),
                    cues: LocalizedCopy(en: "Three points of control: two feet and the stick line.", pt: "Três pontos de controle: dois pés e linha do bastão.", es: "Tres puntos de control: dos pies y línea del bastón.", fr: "Trois points de contrôle: deux pieds et la ligne du bâton."),
                    mistake: LocalizedCopy(en: "Do not let both knees collapse inward.", pt: "Não deixe os joelhos caírem para dentro.", es: "No dejes que las rodillas caigan hacia dentro.", fr: "Ne laisse pas les genoux rentrer."),
                    icon: "figure.strengthtraining.traditional",
                    visual: .stance
                ),
                Drill(
                    name: LocalizedCopy(en: "Lateral shuffle", pt: "Deslocamento lateral", es: "Desplazamiento lateral", fr: "Pas latéral"),
                    summary: LocalizedCopy(en: "Move along a line and stop balanced.", pt: "Mova-se numa linha e pare em equilíbrio.", es: "Muévete por una línea y frena en equilibrio.", fr: "Déplace-toi sur une ligne et arrête-toi stable."),
                    equipment: LocalizedCopy(en: "Tape line, floor line, or two markers.", pt: "Fita no chão, linha ou dois marcadores.", es: "Cinta, línea del suelo o dos marcadores.", fr: "Ruban, ligne au sol ou deux repères."),
                    howTo: LocalizedCopy(en: "Shuffle three steps right, touch the line, shuffle three steps left, freeze for one second.", pt: "Deslize três passos à direita, toque a linha, volte à esquerda e congele um segundo.", es: "Desliza tres pasos a la derecha, toca la línea, vuelve a la izquierda y congela un segundo.", fr: "Glisse trois pas à droite, touche la ligne, reviens à gauche et bloque une seconde."),
                    cues: LocalizedCopy(en: "Feet do not click together. Keep a small gap and stay low.", pt: "Os pés não encostam. Mantenha espaço pequeno e postura baixa.", es: "Los pies no se juntan. Mantén un pequeño espacio y baja postura.", fr: "Les pieds ne se collent pas. Garde un écart et reste bas."),
                    mistake: LocalizedCopy(en: "Avoid bouncing upward between steps.", pt: "Evite saltar para cima entre passos.", es: "Evita rebotar hacia arriba entre pasos.", fr: "Évite de rebondir vers le haut."),
                    icon: "arrow.left.arrow.right",
                    visual: .shuffle
                ),
                Drill(
                    name: LocalizedCopy(en: "Call-and-go", pt: "Chamada e saída", es: "Llamada y salida", fr: "Signal et départ"),
                    summary: LocalizedCopy(en: "React to a side cue, move, and freeze.", pt: "Reaja ao lado indicado, mova-se e congele.", es: "Reacciona al lado indicado, muévete y congela.", fr: "Réagis au côté indiqué, bouge et bloque."),
                    equipment: LocalizedCopy(en: "Phone prompts, partner voice, or the reaction game.", pt: "Comandos do celular, voz de parceiro ou jogo de reação.", es: "Indicaciones del móvil, voz de compañero o juego de reacción.", fr: "Prompts du téléphone, voix d'un partenaire ou jeu de réaction."),
                    howTo: LocalizedCopy(en: "Choose four targets around you. On a cue, step to that side, touch, and return to the center.", pt: "Escolha quatro alvos ao redor. No comando, pise no lado, toque e volte ao centro.", es: "Elige cuatro objetivos alrededor. Con la señal, pisa ese lado, toca y vuelve al centro.", fr: "Choisis quatre cibles autour. Au signal, va toucher puis reviens au centre."),
                    cues: LocalizedCopy(en: "First step is small and fast. Second step stabilizes.", pt: "Primeiro passo pequeno e rápido. Segundo passo estabiliza.", es: "Primer paso corto y rápido. Segundo paso estabiliza.", fr: "Premier pas court et rapide. Deuxième pas stabilise."),
                    mistake: LocalizedCopy(en: "Do not guess before the cue.", pt: "Não antecipe antes do comando.", es: "No adivines antes de la señal.", fr: "Ne pars pas avant le signal."),
                    icon: "bolt.fill",
                    visual: .callGo
                )
            ]
        }
    }
}

enum OriginVisualKind {
    case community
    case field
    case implements
    case memory
    case today
}

struct OriginChapter: Identifiable {
    let id = UUID()
    let title: String
    let subtitle: String
    let body: String
    let icon: String
    let color: Color
    let visual: OriginVisualKind

    static func chapters(for language: AppLanguage) -> [OriginChapter] {
        switch language {
        case .english:
            return [
                OriginChapter(title: "Community before scoreboard", subtitle: "Aukantun and gathering", body: "Palín is often described as a Mapuche game where play, meeting, hospitality, and community relation are connected. The point is not only to win, but to gather people around a shared field and a shared rhythm.", icon: "person.3.fill", color: .blazzerRed, visual: .community),
                OriginChapter(title: "The paliwe", subtitle: "A long field with a center start", body: "Traditional accounts describe a field that is longer than it is wide. Play starts from a central hole or mark, and the end lines become the symbolic exits for scoring.", icon: "rectangle.dashed", color: .blazzerBlue, visual: .field),
                OriginChapter(title: "Pali and wiño", subtitle: "Implements with meaning", body: "The ball, often called pali, and the curved stick, commonly called wiño or weño, are not generic equipment in the cultural story. They are part of the practice and its preparation.", icon: "circle.hexagongrid.fill", color: .blazzerOrange, visual: .implements),
                OriginChapter(title: "Memory and pressure", subtitle: "Change through colonization", body: "Historical sources describe bans, territorial pressure, and later revival. This is why a digital trainer should separate cultural learning from simple sport imitation.", icon: "clock.arrow.circlepath", color: .blazzerRed, visual: .memory),
                OriginChapter(title: "Living practice", subtitle: "Education, clubs, and adaptation", body: "Palín remains a living practice in community, education, and organized sport contexts. This app only adapts movement training; it does not replace learning from Mapuche communities.", icon: "figure.field.hockey", color: .blazzerBlue, visual: .today)
            ]
        case .portuguese:
            return [
                OriginChapter(title: "Comunidade antes do placar", subtitle: "Aukantun e encontro", body: "O palín é descrito como um jogo mapuche em que jogo, encontro, hospitalidade e relação comunitária se conectam. O objetivo não é só vencer, mas reunir pessoas em um campo e ritmo compartilhados.", icon: "person.3.fill", color: .blazzerRed, visual: .community),
                OriginChapter(title: "O paliwe", subtitle: "Campo longo com início central", body: "Relatos tradicionais descrevem um campo mais longo do que largo. O jogo começa em um buraco ou marca central, e as linhas finais funcionam como saídas simbólicas de pontuação.", icon: "rectangle.dashed", color: .blazzerBlue, visual: .field),
                OriginChapter(title: "Pali e wiño", subtitle: "Implementos com sentido", body: "A bola, chamada pali, e o bastão curvo, chamado wiño ou weño, não são equipamento genérico na história cultural. Fazem parte da prática e de sua preparação.", icon: "circle.hexagongrid.fill", color: .blazzerOrange, visual: .implements),
                OriginChapter(title: "Memória e pressão", subtitle: "Mudanças pela colonização", body: "Fontes históricas descrevem proibições, pressão territorial e posterior retomada. Por isso um treinador digital deve separar aprendizado cultural de simples imitação esportiva.", icon: "clock.arrow.circlepath", color: .blazzerRed, visual: .memory),
                OriginChapter(title: "Prática viva", subtitle: "Educação, clubes e adaptação", body: "O palín continua vivo em contextos comunitários, educativos e esportivos. Este app adapta apenas o treino de movimento; não substitui aprender com comunidades mapuche.", icon: "figure.field.hockey", color: .blazzerBlue, visual: .today)
            ]
        case .spanish:
            return [
                OriginChapter(title: "Comunidad antes del marcador", subtitle: "Aukantun y encuentro", body: "El palín se describe como un juego mapuche donde se conectan juego, encuentro, hospitalidad y relación comunitaria. No se trata solo de ganar, sino de reunir personas alrededor de una cancha y un ritmo compartido.", icon: "person.3.fill", color: .blazzerRed, visual: .community),
                OriginChapter(title: "El paliwe", subtitle: "Cancha larga con inicio central", body: "Los relatos tradicionales describen una cancha más larga que ancha. El juego comienza desde un hoyo o marca central, y las líneas de fondo son salidas simbólicas para anotar.", icon: "rectangle.dashed", color: .blazzerBlue, visual: .field),
                OriginChapter(title: "Pali y wiño", subtitle: "Implementos con sentido", body: "La bola, llamada pali, y el bastón curvo, llamado wiño o weño, no son equipo genérico dentro de la historia cultural. Forman parte de la práctica y su preparación.", icon: "circle.hexagongrid.fill", color: .blazzerOrange, visual: .implements),
                OriginChapter(title: "Memoria y presión", subtitle: "Cambio por colonización", body: "Las fuentes históricas describen prohibiciones, presión territorial y posterior revitalización. Por eso un entrenador digital debe separar aprendizaje cultural de simple imitación deportiva.", icon: "clock.arrow.circlepath", color: .blazzerRed, visual: .memory),
                OriginChapter(title: "Práctica viva", subtitle: "Educación, clubes y adaptación", body: "El palín sigue vivo en contextos comunitarios, educativos y deportivos. Esta app solo adapta el entrenamiento de movimiento; no reemplaza aprender con comunidades mapuche.", icon: "figure.field.hockey", color: .blazzerBlue, visual: .today)
            ]
        case .french:
            return [
                OriginChapter(title: "Communauté avant score", subtitle: "Aukantun et rencontre", body: "Le palín est décrit comme un jeu mapuche reliant jeu, rencontre, hospitalité et communauté. Il ne s'agit pas seulement de gagner, mais de réunir des personnes autour d'un terrain et d'un rythme partagé.", icon: "person.3.fill", color: .blazzerRed, visual: .community),
                OriginChapter(title: "Le paliwe", subtitle: "Terrain long et départ central", body: "Les récits traditionnels décrivent un terrain plus long que large. Le jeu commence depuis un trou ou repère central, et les lignes de fond servent de sorties symboliques pour marquer.", icon: "rectangle.dashed", color: .blazzerBlue, visual: .field),
                OriginChapter(title: "Pali et wiño", subtitle: "Objets porteurs de sens", body: "La balle, appelée pali, et le bâton courbe, appelé wiño ou weño, ne sont pas un simple équipement dans l'histoire culturelle. Ils font partie de la pratique et de sa préparation.", icon: "circle.hexagongrid.fill", color: .blazzerOrange, visual: .implements),
                OriginChapter(title: "Mémoire et pression", subtitle: "Transformations coloniales", body: "Les sources historiques évoquent interdictions, pression territoriale et revitalisation. Un coach numérique doit donc distinguer apprentissage culturel et imitation sportive.", icon: "clock.arrow.circlepath", color: .blazzerRed, visual: .memory),
                OriginChapter(title: "Pratique vivante", subtitle: "Éducation, clubs, adaptation", body: "Le palín reste vivant dans des contextes communautaires, éducatifs et sportifs. Cette app adapte seulement l'entraînement du mouvement; elle ne remplace pas l'apprentissage auprès des communautés mapuche.", icon: "figure.field.hockey", color: .blazzerBlue, visual: .today)
            ]
        }
    }
}

enum RuleVisualKind {
    case start
    case score
    case teams
    case safety
    case adapted
}

struct RuleChapter: Identifiable {
    let id = UUID()
    let title: String
    let body: String
    let examples: [String]
    let icon: String
    let color: Color
    let visual: RuleVisualKind

    static func chapters(for language: AppLanguage) -> [RuleChapter] {
        switch language {
        case .english:
            return [
                RuleChapter(title: "Starting play", body: "The pali begins at the center. In an adapted session, both players start outside the center mark and one controlled push begins the rally.", examples: ["Place a soft ball on the center dot.", "Both sticks stay low before the first touch."], icon: "play.fill", color: .blazzerRed, visual: .start),
                RuleChapter(title: "Scoring", body: "A point is earned by moving the ball across the opponent's end line, often described as the tripalwe or exit. For practice, the ball must cross under control.", examples: ["A rushed high hit does not count in home rules.", "Control after the line is better than power."], icon: "target", color: .blazzerBlue, visual: .score),
                RuleChapter(title: "Teams and matchups", body: "Players may be paired across the field. Traditions vary, but equal sides and mutual respect matter more than a fixed digital format.", examples: ["2v2 in a yard works for learning.", "Solo mode uses gates instead of opponents."], icon: "person.3.fill", color: .blazzerOrange, visual: .teams),
                RuleChapter(title: "Safety line", body: "This app uses adapted safety rules: no high stick, no hard indoor ball, no swinging near people, and no body contact.", examples: ["Use socks indoors.", "Stop immediately if someone enters the lane."], icon: "shield.fill", color: .blazzerRed, visual: .safety),
                RuleChapter(title: "Home adaptation", body: "Shoes can become gates, tape can become end lines, and a broom handle can teach control. The cultural lesson stays visible even when equipment is improvised.", examples: ["Two shoes = gate.", "Hallway line = end line.", "Timer = short round."], icon: "house.fill", color: .blazzerBlue, visual: .adapted)
            ]
        case .portuguese:
            return [
                RuleChapter(title: "Início do jogo", body: "O pali começa no centro. Em sessão adaptada, os jogadores ficam fora da marca central e um empurrão controlado inicia a jogada.", examples: ["Coloque uma bola macia no ponto central.", "Os bastões ficam baixos antes do primeiro toque."], icon: "play.fill", color: .blazzerRed, visual: .start),
                RuleChapter(title: "Pontuação", body: "Marca-se ponto ao levar a bola pela linha final adversária, descrita como tripalwe ou saída. No treino, a bola deve cruzar sob controle.", examples: ["Golpe alto e apressado não conta em casa.", "Controle depois da linha vale mais que força."], icon: "target", color: .blazzerBlue, visual: .score),
                RuleChapter(title: "Equipes e pares", body: "Jogadores podem se alinhar em pares no campo. As tradições variam, mas lados iguais e respeito mútuo importam mais que um formato fixo.", examples: ["2v2 no quintal serve para aprender.", "Modo solo usa portas em vez de rivais."], icon: "person.3.fill", color: .blazzerOrange, visual: .teams),
                RuleChapter(title: "Linha de segurança", body: "O app usa regras adaptadas: sem bastão alto, sem bola dura em casa, sem balançar perto de pessoas e sem contato corporal.", examples: ["Use meias dentro de casa.", "Pare se alguém entrar no corredor."], icon: "shield.fill", color: .blazzerRed, visual: .safety),
                RuleChapter(title: "Adaptação em casa", body: "Tênis viram portas, fita vira linha final e cabo de vassoura ensina controle. A lição cultural continua visível mesmo com equipamento improvisado.", examples: ["Dois tênis = porta.", "Linha do corredor = fundo.", "Timer = rodada curta."], icon: "house.fill", color: .blazzerBlue, visual: .adapted)
            ]
        case .spanish:
            return [
                RuleChapter(title: "Inicio del juego", body: "El pali comienza en el centro. En una sesión adaptada, ambos jugadores parten fuera de la marca central y un empuje controlado inicia la jugada.", examples: ["Coloca una pelota blanda en el punto central.", "Los bastones se mantienen bajos antes del primer toque."], icon: "play.fill", color: .blazzerRed, visual: .start),
                RuleChapter(title: "Puntuación", body: "Se anota al mover la bola más allá de la línea final rival, descrita como tripalwe o salida. En práctica, la bola debe cruzar con control.", examples: ["Un golpe alto y apurado no cuenta en casa.", "Control después de la línea vale más que fuerza."], icon: "target", color: .blazzerBlue, visual: .score),
                RuleChapter(title: "Equipos y duelos", body: "Los jugadores pueden alinearse por pares en la cancha. Las tradiciones varían, pero lados iguales y respeto mutuo importan más que un formato fijo.", examples: ["2v2 en patio sirve para aprender.", "Modo solo usa puertas en lugar de rivales."], icon: "person.3.fill", color: .blazzerOrange, visual: .teams),
                RuleChapter(title: "Línea de seguridad", body: "La app usa reglas adaptadas: sin bastón alto, sin pelota dura en interior, sin balancear cerca de personas y sin contacto corporal.", examples: ["Usa calcetines dentro de casa.", "Para si alguien entra en el carril."], icon: "shield.fill", color: .blazzerRed, visual: .safety),
                RuleChapter(title: "Adaptación en casa", body: "Las zapatillas pueden ser puertas, la cinta puede ser línea final y un palo de escoba enseña control. La lección cultural sigue visible aunque el equipo sea improvisado.", examples: ["Dos zapatillas = puerta.", "Línea del pasillo = fondo.", "Temporizador = ronda corta."], icon: "house.fill", color: .blazzerBlue, visual: .adapted)
            ]
        case .french:
            return [
                RuleChapter(title: "Début du jeu", body: "Le pali commence au centre. En séance adaptée, les joueurs partent hors du repère central et une poussée contrôlée lance l'échange.", examples: ["Place une balle souple au centre.", "Les bâtons restent bas avant le premier contact."], icon: "play.fill", color: .blazzerRed, visual: .start),
                RuleChapter(title: "Marquer", body: "On marque en faisant franchir la ligne de fond adverse, décrite comme tripalwe ou sortie. En pratique, la balle doit passer sous contrôle.", examples: ["Un coup haut et précipité ne compte pas à la maison.", "Le contrôle après la ligne vaut mieux que la force."], icon: "target", color: .blazzerBlue, visual: .score),
                RuleChapter(title: "Équipes et duels", body: "Les joueurs peuvent être associés face à face sur le terrain. Les traditions varient, mais l'égalité des côtés et le respect comptent plus qu'un format fixe.", examples: ["2v2 dans une cour suffit pour apprendre.", "Le solo remplace l'adversaire par des portes."], icon: "person.3.fill", color: .blazzerOrange, visual: .teams),
                RuleChapter(title: "Sécurité", body: "L'app applique des règles adaptées: pas de bâton haut, pas de balle dure en intérieur, pas de geste près des personnes et pas de contact corporel.", examples: ["Utilise des chaussettes à l'intérieur.", "Arrête si quelqu'un entre dans la zone."], icon: "shield.fill", color: .blazzerRed, visual: .safety),
                RuleChapter(title: "Adaptation maison", body: "Des chaussures deviennent des portes, du ruban devient une ligne et un manche à balai enseigne le contrôle. La leçon culturelle reste visible même avec du matériel improvisé.", examples: ["Deux chaussures = porte.", "Ligne du couloir = fond.", "Minuteur = manche courte."], icon: "house.fill", color: .blazzerBlue, visual: .adapted)
            ]
        }
    }
}

struct MatchLog: Identifiable {
    let id = UUID()
    let teamA: String
    let teamB: String
    let scoreA: Int
    let scoreB: Int
    let focus: String

    static let samples = [
        MatchLog(teamA: "Red", teamB: "Blue", scoreA: 4, scoreB: 3, focus: "reaction after pass"),
        MatchLog(teamA: "North", teamB: "South", scoreA: 2, scoreB: 2, focus: "balanced stance")
    ]
}

extension Color {
    static let blazzerRed = Color(red: 0.88, green: 0.08, blue: 0.12)
    static let blazzerPink = Color(red: 0.73, green: 0.08, blue: 0.22)
    static let blazzerOrange = Color(red: 1.00, green: 0.43, blue: 0.08)
    static let blazzerBlue = Color(red: 0.07, green: 0.10, blue: 0.18)
    static let blazzerInk = Color(red: 0.07, green: 0.08, blue: 0.12)
    static let blazzerSurface = Color(red: 0.98, green: 0.97, blue: 0.95)
}

#Preview {
    ContentView()
}
