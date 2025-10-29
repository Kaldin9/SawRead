//
//  GlassStyle.swift
//  SawRead
//
//

import SwiftUI

extension View {
    /// Градиентный фон всего экрана (тёмный → чуть светлее вниз)
    func glassScreenBackground() -> some View {
        self.background(
            LinearGradient(
                colors: [Color.black, Color(red: 0.06, green: 0.06, blue: 0.1)],
                startPoint: .top, endPoint: .bottom)
            .ignoresSafeArea()
        )
    }
    /// Стеклянная карточка
    func glassCard(cornerRadius: CGFloat = 20) -> some View {
        self
            .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .stroke(Color.white.opacity(0.12), lineWidth: 1)
            )
    }
}
