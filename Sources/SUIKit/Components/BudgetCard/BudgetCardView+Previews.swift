import SwiftUI

private struct BudgetCardPreviewHost: View {
    @State private var balancePeriod: PeriodSelection = .currentMonth
    @State private var sharedPeriod: PeriodSelection = .currentMonth

    private let locale = Locale(identifier: "ru_RU")

    private var balance: BudgetBalanceCardData {
        BudgetBalanceCardData(
            title: "Баланс",
            amount: "1 740 000 ₽",
            subtitle: "Доступные средства",
            incomeLabel: "Доход",
            incomeAmount: "4 200 000 ₽",
            expenseLabel: "Расходы",
            expenseAmount: "2 460 000 ₽",
            progress: 0.41,
            progressLabel: "41%",
            period: balancePeriod
        )
    }

    private var shared: BudgetSharedCardData {
        BudgetSharedCardData(
            title: "Совместный бюджет",
            amount: "89 500 ₽",
            subtitle: "Общий баланс",
            firstParticipant: BudgetCardParticipant(name: "Ты", avatarText: "А", amount: "52 000 ₽"),
            secondParticipant: BudgetCardParticipant(name: "Партнёр", avatarText: "М", amount: "37 500 ₽"),
            period: sharedPeriod
        )
    }

    private let savings = BudgetSavingsCardData(
        title: "Накопление",
        tag: "Автомобиль",
        amount: "320 000 ₽",
        subtitle: "Накоплено",
        goalLabel: "Цель: 500 000 ₽",
        progress: 0.64,
        progressLabel: "64%",
        savedLabel: "Накоплено",
        remainingAmount: "180 000 ₽",
        remainingLabel: "Осталось накопить"
    )

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                BudgetCardView(balance: balance, presentation: .expanded, locale: locale) { balancePeriod = $0 }
                BudgetCardView(shared: shared, presentation: .expanded, locale: locale) { sharedPeriod = $0 }
                BudgetCardView(savings: savings, presentation: .expanded)
                BudgetCardView(balance: balance, presentation: .collapsed, locale: locale) { balancePeriod = $0 }
                BudgetCardView(shared: shared, presentation: .collapsed, locale: locale) { sharedPeriod = $0 }
                BudgetCardView(savings: savings, presentation: .collapsed)
            }
            .padding(20)
        }
        .background(Color(uiColor: .secondarySystemBackground))
    }
}

struct BudgetCardView_Previews: PreviewProvider {
    static var previews: some View {
        BudgetCardPreviewHost()
            .previewDisplayName("Budget Card")
    }
}

private struct RedesignedBudgetCardPreview: View {
    let amount: String
    let isNegative: Bool
    let incomeAmount: String
    let expenseAmount: String

    var body: some View {
        VStack(spacing: 16) {
            BudgetCardView(
                balance: BudgetBalanceCardData(
                    title: "Личный бюджет", amount: amount, subtitle: "Баланс за период",
                    incomeLabel: "Доходы", incomeAmount: incomeAmount,
                    expenseLabel: "Расходы", expenseAmount: expenseAmount,
                    progress: nil, progressLabel: nil, period: .currentMonth,
                    periodCaption: "Декабрь", isNegative: isNegative
                ),
                presentation: .expanded,
                appearance: .redesigned,
                collapseProgress: 1
            )
            .frame(height: 220)

            BudgetCardView(
                savings: BudgetSavingsCardData(
                    title: "Накопление", amount: "32 000 ₽", subtitle: "Накоплено",
                    emptyGoalLabel: "Цель накопления не задана"
                ),
                presentation: .expanded,
                appearance: .redesigned,
                collapseProgress: 1
            )
            .frame(height: 220)
        }
        .padding(16)
        .background(DashboardListStyle.canvas)
    }
}

#Preview("Budget · Indigo") {
    RedesignedBudgetCardPreview(
        amount: "38 640,50 ₽", isNegative: false, incomeAmount: "+124 000 ₽", expenseAmount: "−85 359,50 ₽"
    )
    .preferredColorScheme(.light)
}

#Preview("Budget · Dark") {
    RedesignedBudgetCardPreview(
        amount: "−21 860 ₽", isNegative: true, incomeAmount: "+63 500 ₽", expenseAmount: "−85 360 ₽"
    )
    .preferredColorScheme(.dark)
}

#Preview("Budget · Empty") {
    RedesignedBudgetCardPreview(amount: "0 ₽", isNegative: false, incomeAmount: "0 ₽", expenseAmount: "0 ₽")
        .preferredColorScheme(.light)
}
