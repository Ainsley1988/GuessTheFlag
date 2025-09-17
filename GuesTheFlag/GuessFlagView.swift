//
//  GuessFlagView.swift
//  GuesTheFlag
//
//  Created by Ainsley Hanson on 9/17/25.
//

import SwiftUI

struct GuessFlagView: View {
    @State private var countries = ["Estonia", "France", "Germany", "Ireland", "Italy", "Nigeria", "Poland", "Spain", "UK", "Ukraine", "US"].shuffled()
    @State private var  scoreTitle=""
    @State private var showingScore = false
    @State private var score: Int = 0
    @State private var questioncount:Int = 0
    @State private var attempts: Int = 0
    let totalQuestion:Int = 8
    @State private var showingGamerOver: Bool = false
    @State private var correctAnswer = Int.random(in: 0..<3)
    @State private var shake = false
    @State private var sparkle = false
    var body: some View {
        ZStack{
            Color.blue
            VStack(spacing:30){
                HStack{
                    Text("\(questioncount)/\(totalQuestion)").frame(width: 50,height: 30).padding(5).background(Color.white).cornerRadius(30)
                    
                    Spacer()
                    
                                    ZStack{
                                        Text("\(score)").frame(width: 50,height: 30).padding(5).background(Color.white).cornerRadius(30)
                                    
                    if sparkle{
                        Image(systemName: "sparkles")
                            .font(.system(size: 30))
                                                .foregroundColor(.yellow)
                                                .transition(.scale.combined(with: .opacity))
                                                .animation(.spring(), value: sparkle).offset(x:20)
                        
                    }
                                    }
                   
                    
                  
                    
                }
                

                VStack{
                    Text("Tap the flag of")
                        .foregroundStyle(.secondary)
                        .font(.subheadline.weight(.heavy))
                    Text(countries[correctAnswer])
                        .foregroundStyle(.secondary)
                        .font(.largeTitle.weight(.semibold))
                    
                }
                
                
                
                ForEach(0..<3){ number in
                    
                    Button {
                        flagTapped(number)
                    } label: {
                        Image(countries[number])
                            .clipShape(.capsule)
                            .shadow(radius: 5)
                    }
                }
                
                
                HStack{
                    ForEach(0..<attempts, id:\.self){ _ in
                        Image(systemName: "heart.fill")
                                .font(.system(size: 40))
                                .foregroundColor(.red).offset(x: shake ? -10 : 0 )
                                .scaleEffect(shake ? 1.2 : 1.0) // grow & shrink
                                               .animation(
                                                   .interpolatingSpring(stiffness: 200, damping: 5)
                                                       .repeatCount(1, autoreverses: true),
                                                   value: shake
                                               )
                        
                        
                    }
                   
                    
                }
                
            }.padding()
            
            .alert(scoreTitle, isPresented: $showingGamerOver){
                Button("Restart",action:restartGame)
            } message: {
                Text("Your final score is \(score)/8")
            }
           
          
               
            
            
        }.ignoresSafeArea()
        
        
       
        
    }
    
    
    func flagTapped(_ number: Int) {
        questioncount += 1
      
        if number == correctAnswer {
            scoreTitle = "Correct!"
            score+=1
            triggerSparkle()
           nextQuestion()
        } else {
            attempts+=1
            scoreTitle = "Wrong!"
            showingScore = true
            triggerShake()
        }
        
        
    }
    
    func askQuestion(){
        countries.shuffle()
        correctAnswer = Int.random(in: 0..<3)
        
    }
    func nextQuestion(){
       
        if questioncount == 8 {
            showingGamerOver = true
        }
        else{
            askQuestion()
        }
    }
    func restartGame(){
        score = 0
        questioncount = 0
        countries.shuffle()
        correctAnswer = Int.random(in: 0..<3)
    }
    
    func triggerShake(){
        shake = true
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.4){
            shake = false
        }
        
       
        
        
    }
    
    func triggerSparkle(){
        sparkle = true
        DispatchQueue.main.asyncAfter(deadline: .now() + 1){
            sparkle = false
        }
        
    }
}

#Preview {
    GuessFlagView()
}
