//
//  WeatherTab.swift
//  Homework3
//
//  Created by Karla Pisonic on 20.05.2026..
//

import SwiftUI

struct WeatherTab: View {
    @State private var sunny: Bool = true

    @State private var rayLength: CGFloat = 60
    @State private var rayOffset: CGFloat = 100

    var body: some View {
        ZStack {
            (sunny ? Color(red: 0.2, green: 0.55, blue: 1.0) : Color(red: 0.7, green: 0.7, blue: 0.75))
                .ignoresSafeArea()
                .animation(.easeInOut(duration: 0.6), value: sunny)

            VStack(spacing: 40) {
                Spacer()
                
                weatherDisplay
                
                cityName
                
                Spacer()
            }
        }
        .onTapGesture {
            withAnimation(.easeInOut(duration: 0.6)) {
                sunny.toggle()
            }
        }
      
        .onAppear {
            withAnimation(
                .easeInOut(duration: 2.5)
                .repeatForever(autoreverses: true)
            ) {
                rayLength = 80
                rayOffset = 110
            }
        }
    }

    @ViewBuilder
    private var weatherDisplay: some View {
        ZStack {
            SunRaysView(rayLength: rayLength, rayOffset: rayOffset)
                .zIndex(0)

            Circle()
                .fill(Color(red: 1.0, green: 0.8, blue: 0.0))
                .frame(width: 140, height: 140)
                .zIndex(1)

            if !sunny {
                Image(systemName: "cloud.fill")
                    .font(.system(size: 110))
                    .foregroundStyle(.white)
                    .offset(x: -30, y: 30)
                    .zIndex(2)
                    .shadow(color: .black.opacity(0.25), radius: 6, x: 0, y: 4)
                    .transition(.move(edge: .leading).combined(with: .opacity))

                Image(systemName: "cloud.fill")
                    .font(.system(size: 120))
                    .foregroundStyle(.white)
                    .offset(x: 35, y: 70)
                    .zIndex(3)
                    .shadow(color: .black.opacity(0.25), radius: 6, x: 0, y: 4)
                    //.transition(.move(edge: .trailing).combined(with: .opacity))
                    .transition(.cloudTransition)
                
                Image(systemName: "cloud.fill")
                    .font(.system(size: 80))
                    .foregroundStyle(.white.opacity(0.3))
                    .offset(x: -60, y: -20)
                    .zIndex(0)
                    //.transition(.move(edge: .leading).combined(with: .opacity))
                    .transition(.cloudTransition)
                
                Image(systemName: "cloud.fill")
                    .font(.system(size: 80))
                    .foregroundStyle(.white.opacity(0.3))
                    .offset(x: 55, y: -50)
                    .zIndex(0)
                    .transition(.move(edge: .trailing).combined(with: .opacity))
                

            }
        }
        .frame(width: 320, height: 320)
    }

    private var cityName: some View {
        VStack(spacing: 8) {
            Text("Zagreb")
                .font(.largeTitle)
                .fontWeight(.bold)
                .foregroundStyle(.white)

            Text(sunny ? "24°" : "18°")
                .font(.system(size: 80, weight: .thin))
                .foregroundStyle(.white)
                .contentTransition(.numericText())
                .animation(.easeInOut(duration: 0.4), value: sunny)
        }
    }
}

struct RayShape: Shape {   //draw rays as triangles
    func path(in rect: CGRect) -> Path {
        var path = Path()
        let w = rect.width
        let h = rect.height

        path.move(to: CGPoint(x: w * 0.5, y: 0))
        path.addLine(to: CGPoint(x: w, y: h))
        path.addLine(to: CGPoint(x: 0, y: h))
        path.closeSubpath()
        return path
    }
}

struct SunRaysView: View {
    var rayLength: CGFloat
    var rayOffset: CGFloat

    var body: some View {
        ZStack {
            ForEach(0..<12, id: \.self) { i in
                RayShape()
                    .fill(Color(red: 1.0, green: 0.82, blue: 0.1).opacity(0.7))
                    .frame(width: 40, height: rayLength)
                    .offset(y: -rayOffset)
                    .rotationEffect(.degrees(Double(i) * 30))
            }
        }
        .blur(radius: 6)
    }
}

#Preview {
    WeatherTab()
}
