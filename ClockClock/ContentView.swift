//
//  ContentView.swift
//  ClockClock
//
//  Created by 袁星 on 2026/4/29.
//

import SwiftUI
import Combine

// MARK: - Colors
private let accentBlue  = Color(red: 0.29, green: 0.62, blue: 1.0)   // #4A9EFF
private let bgColor     = Color(red: 0.07, green: 0.08, blue: 0.11)  // #0D1117
private let clockFace   = Color(red: 0.12, green: 0.14, blue: 0.18)

// MARK: - ContentView
struct ContentView: View {
    @State private var currentTime      = Date()
    @State private var currentQuoteIndex = 0
    @State private var quoteOpacity: Double = 1.0

    private let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()

    var body: some View {
        ZStack {
            bgColor.ignoresSafeArea()

            VStack(spacing: 0) {
                Spacer(minLength: 24)

                AnalogClockView(date: currentTime)
                    .frame(width: 280, height: 280)

                Spacer(minLength: 20)

                DigitalTimeView(date: currentTime)

                Spacer(minLength: 6)

                DateLabelView(date: currentTime)

                Spacer(minLength: 32)

                QuoteView(quote: quotes[currentQuoteIndex])
                    .opacity(quoteOpacity)
                    .padding(.horizontal, 28)
                    .gesture(
                        DragGesture(minimumDistance: 40)
                            .onEnded { value in
                                guard abs(value.translation.width) > abs(value.translation.height) else { return }
                                let next = value.translation.width < 0
                                    ? (currentQuoteIndex + 1) % quotes.count
                                    : (currentQuoteIndex - 1 + quotes.count) % quotes.count
                                withAnimation(.easeOut(duration: 0.25)) { quoteOpacity = 0 }
                                DispatchQueue.main.asyncAfter(deadline: .now() + 0.28) {
                                    currentQuoteIndex = next
                                    withAnimation(.easeIn(duration: 0.3)) { quoteOpacity = 1 }
                                }
                            }
                    )

                Spacer(minLength: 20)
            }
        }
        .onReceive(timer) { newTime in
            currentTime = newTime
            checkQuoteUpdate(for: newTime)
        }
        .onAppear {
            currentQuoteIndex = initialQuoteIndex()
        }
    }

    // Pick a quote based on current half-hour slot so it's deterministic
    private func initialQuoteIndex() -> Int {
        let cal = Calendar.current
        let h   = cal.component(.hour,   from: Date())
        let m   = cal.component(.minute, from: Date())
        let slot = h * 2 + (m >= 30 ? 1 : 0)
        return slot % quotes.count
    }

    private func checkQuoteUpdate(for date: Date) {
        let cal = Calendar.current
        let m   = cal.component(.minute, from: date)
        let s   = cal.component(.second, from: date)
        // Switch at :00 and :30 each hour
        if s == 0 && (m == 0 || m == 30) {
            withAnimation(.easeOut(duration: 0.4)) { quoteOpacity = 0 }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.45) {
                currentQuoteIndex = (currentQuoteIndex + 1) % quotes.count
                withAnimation(.easeIn(duration: 0.5)) { quoteOpacity = 1 }
            }
        }
    }
}

// MARK: - AnalogClockView
struct AnalogClockView: View {
    let date: Date

    private var components: (hour: Int, minute: Int, second: Int) {
        let cal = Calendar.current
        return (
            cal.component(.hour,   from: date),
            cal.component(.minute, from: date),
            cal.component(.second, from: date)
        )
    }

    var body: some View {
        GeometryReader { geo in
            let size   = min(geo.size.width, geo.size.height)
            let center = CGPoint(x: geo.size.width / 2, y: geo.size.height / 2)
            let radius = size / 2

            ZStack {
                // Subtle face background
                Circle()
                    .fill(clockFace.opacity(0.45))
                    .frame(width: size, height: size)

                // Tick marks
                Canvas { ctx, _ in
                    for i in 0..<60 {
                        let angle  = Double(i) / 60.0 * 2 * .pi - .pi / 2
                        let isHour = i % 5 == 0
                        let inner  = radius * (isHour ? 0.80 : 0.87)
                        let outer  = radius * 0.94
                        let start  = CGPoint(
                            x: center.x + cos(angle) * inner,
                            y: center.y + sin(angle) * inner
                        )
                        let end = CGPoint(
                            x: center.x + cos(angle) * outer,
                            y: center.y + sin(angle) * outer
                        )
                        var path = Path()
                        path.move(to: start)
                        path.addLine(to: end)
                        ctx.stroke(
                            path,
                            with: .color(isHour ? .white.opacity(0.9) : .white.opacity(0.35)),
                            lineWidth: isHour ? 2.0 : 1.0
                        )
                    }
                }
                .frame(width: size, height: size)

                // Hour numerals: 12, 3, 6, 9
                ForEach([12, 3, 6, 9], id: \.self) { n in
                    let angle  = Double(n) / 12.0 * 2 * .pi - .pi / 2
                    let nr     = radius * 0.68
                    Text("\(n)")
                        .font(.system(size: size * 0.07, weight: .medium, design: .rounded))
                        .foregroundColor(.white.opacity(0.85))
                        .position(
                            x: center.x + cos(angle) * nr,
                            y: center.y + sin(angle) * nr
                        )
                }

                // Progress arc (seconds within minute)
                let secFraction = Double(components.second) / 60.0
                Circle()
                    .trim(from: 0, to: secFraction)
                    .stroke(
                        accentBlue,
                        style: StrokeStyle(lineWidth: 3, lineCap: .round)
                    )
                    .frame(width: size * 0.97, height: size * 0.97)
                    .rotationEffect(.degrees(-90))

                // Arc leading dot
                let arcAngle = secFraction * 2 * .pi - .pi / 2
                let arcR     = size * 0.97 / 2
                Circle()
                    .fill(accentBlue)
                    .frame(width: 7, height: 7)
                    .position(
                        x: center.x + cos(arcAngle) * arcR,
                        y: center.y + sin(arcAngle) * arcR
                    )

                // Hour hand
                HandView(
                    angle: hourAngle,
                    length: radius * 0.50,
                    width: 4.5,
                    color: .white,
                    center: center
                )

                // Minute hand
                HandView(
                    angle: minuteAngle,
                    length: radius * 0.68,
                    width: 3.0,
                    color: .white,
                    center: center
                )

                // Second hand
                HandView(
                    angle: secondAngle,
                    length: radius * 0.73,
                    width: 1.5,
                    color: accentBlue,
                    center: center
                )

                // Center dot
                Circle()
                    .fill(accentBlue)
                    .frame(width: 10, height: 10)
                    .position(center)
            }
        }
    }

    private var hourAngle: Double {
        let h = Double(components.hour % 12)
        let m = Double(components.minute)
        return (h / 12.0 + m / 720.0) * 2 * .pi - .pi / 2
    }

    private var minuteAngle: Double {
        let m = Double(components.minute)
        let s = Double(components.second)
        return (m / 60.0 + s / 3600.0) * 2 * .pi - .pi / 2
    }

    private var secondAngle: Double {
        Double(components.second) / 60.0 * 2 * .pi - .pi / 2
    }
}

// MARK: - HandView
private struct HandView: View {
    let angle:  Double
    let length: Double
    let width:  Double
    let color:  Color
    let center: CGPoint

    var body: some View {
        let tip = CGPoint(
            x: center.x + cos(angle) * length,
            y: center.y + sin(angle) * length
        )
        let tail = CGPoint(
            x: center.x - cos(angle) * length * 0.18,
            y: center.y - sin(angle) * length * 0.18
        )
        Canvas { ctx, _ in
            var path = Path()
            path.move(to: tail)
            path.addLine(to: tip)
            ctx.stroke(
                path,
                with: .color(color),
                style: StrokeStyle(lineWidth: width, lineCap: .round)
            )
        }
    }
}

// MARK: - DigitalTimeView
struct DigitalTimeView: View {
    let date: Date

    private var parts: (hhmm: String, colon: String, ss: String) {
        let f = DateFormatter()
        f.dateFormat = "HH:mm"
        let hhmm = f.string(from: date)

        let fs = DateFormatter()
        fs.dateFormat = "ss"
        let ss = fs.string(from: date)
        return (hhmm, ":", ss)
    }

    var body: some View {
        HStack(spacing: 0) {
            Text(parts.hhmm)
                .font(.system(size: 52, weight: .bold, design: .monospaced))
                .foregroundColor(.white)
            Text(parts.colon)
                .font(.system(size: 52, weight: .bold, design: .monospaced))
                .foregroundColor(accentBlue)
            Text(parts.ss)
                .font(.system(size: 52, weight: .bold, design: .monospaced))
                .foregroundColor(accentBlue)
        }
        .monospacedDigit()
    }
}

// MARK: - DateLabelView
struct DateLabelView: View {
    let date: Date

    private var dateString: String {
        let f = DateFormatter()
        f.locale = Locale(identifier: "zh_CN")
        f.dateFormat = "yyyy年M月d日  EEEE"
        return f.string(from: date)
    }

    var body: some View {
        Text(dateString)
            .font(.system(size: 14, weight: .regular))
            .foregroundColor(.white.opacity(0.45))
    }
}

// MARK: - QuoteView
struct QuoteView: View {
    let quote: Quote

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            // Opening quote mark
            Text("\u{275D}")   // ❝  heavy double turned comma quotation mark
                .font(.system(size: 38, weight: .bold))
                .foregroundColor(accentBlue)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.bottom, -6)

            // Quote text
            Text(quote.text)
                .font(.system(size: 17, weight: .regular))
                .foregroundColor(.white.opacity(0.90))
                .lineSpacing(5)
                .fixedSize(horizontal: false, vertical: true)
                .frame(maxWidth: .infinity, alignment: .leading)

            // Author
            Text("— \(quote.author)")
                .font(.system(size: 13, weight: .regular))
                .foregroundColor(.white.opacity(0.40))
                .frame(maxWidth: .infinity, alignment: .trailing)
        }
        .padding(20)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.white.opacity(0.05))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color.white.opacity(0.07), lineWidth: 1)
        )
    }
}

// MARK: - Preview
#Preview {
    ContentView()
}
