//
//  NeighborhoodDataFetcher.swift
//  Sim Data
//
//  Created by RAJESH MURALIDHARAN on 7/28/25.
//

import Swift
import Foundation
import FoundationModels

@Observable
class NeighborhoodDataFetcher {
    
    static let shared = NeighborhoodDataFetcher( )
    
    private var model = SystemLanguageModel.default
    var session : LanguageModelSession?
    var isResponding = false
    var llmResponse = ""
    var includeSchema = true
    
    init( ) {
        let instructions = loadInstructions()
        initiateSessionWith(instructions: instructions)
    }
    
    func loadInstructions() -> String {
        let bundle = Bundle.main
        guard let path = bundle.path(forResource: "neighborhoodinstruction", ofType: "txt") else {
            fatalError("Instruction.txt not found")
        }
        do {
            return try String(contentsOfFile: path, encoding: .utf8)
        } catch {
            fatalError("Failed to read Instructions.txt: \(error)")
        }
    }
    
    func initiateSessionWith(instructions: String) -> Void {
        session = LanguageModelSession(instructions: instructions)
        session?.prewarm()
    }
    
    func fetch(prompt: String) async -> AsyncStream<NeighborhoodsData.PartiallyGenerated> {
        
        return AsyncStream<NeighborhoodsData.PartiallyGenerated>{ continuation in
            Task {
                let stream  = session?.streamResponse(to: prompt, generating: NeighborhoodsData.self, options: GenerationOptions(temperature: 0.1))
                guard let stream else {
                    return
                }
                do {
                    for try await partialResponse in stream {
                        continuation.yield(partialResponse.content)
                        
                    }
                    
                } catch LanguageModelSession.GenerationError.guardrailViolation {
                    logGuardilineViolation(entry: session?.transcript.last)
                }
            }
        }
            
         
    }
    
    func fetchSync(prompt: String) async -> NeighborhoodsData? {
        
        
        
            
            
        do {
            let response  = try await session?.respond(to: prompt, generating: NeighborhoodsData.self, includeSchemaInPrompt: includeSchema,options: GenerationOptions(temperature: 0.1))
            includeSchema = false
            return response?.content
            
        } catch LanguageModelSession.GenerationError.guardrailViolation {
            logGuardilineViolation(entry: session?.transcript.last)
        }
        catch is Error {
            
        }
    
        return nil
    
            
            
         
    }
    
    func logGuardilineViolation(entry: Transcript.Entry?) -> Void {
        
      
    }
    
    func saveToFile(text: String) -> Void {
        let fileManager = FileManager.default
        let urls = fileManager.urls(for: .documentDirectory, in: .userDomainMask)
        let documentDirectoryUrl = urls[0]
        let fileUrl = documentDirectoryUrl.appendingPathComponent("simdata.json")
        do {
            try text.write(to: fileUrl, atomically: true, encoding: .utf8)
        } catch {
            
        }
    }
       
    
   
}
