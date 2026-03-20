import Foundation
import SwiftUI
import FirebaseAuth
import FirebaseFirestore
import Combine

struct Assignment: Identifiable {
    let id: String
    let title: String
    let score: Double
    let maxScore: Double
    let date: Date
}

struct Category: Identifiable {
    let id: String
    let name: String
    let weight: Double
    var assignments: [Assignment]
}

class SubjectViewModel: ObservableObject {
    
    @Published var categories: [Category] = []
    
    private let db = Firestore.firestore()
    
    func loadData(subjectId: String) async {
        
        guard let uid = Auth.auth().currentUser?.uid else { return }
        
        do {
            
            let categoriesSnapshot = try await db
                .collection("users")
                .document(uid)
                .collection("subjects")
                .document(subjectId)
                .collection("categories")
                .getDocuments()
            
            var loadedCategories: [Category] = []
            
            for categoryDoc in categoriesSnapshot.documents {
                
                let categoryId = categoryDoc.documentID
                let name = categoryDoc["name"] as? String ?? ""
                let weight = Double(categoryDoc["weight"] as? String ?? "0") ?? 0
                
                let assignmentsSnapshot = try await db
                    .collection("users")
                    .document(uid)
                    .collection("subjects")
                    .document(subjectId)
                    .collection("categories")
                    .document(categoryId)
                    .collection("assignments")
                    .order(by: "date")
                    .getDocuments()
                
                let assignments: [Assignment] = assignmentsSnapshot.documents.map { doc in
                    
                    Assignment(
                        id: doc.documentID,
                        title: doc["title"] as? String ?? "",
                        score: Double(doc["score"] as? String ?? "0") ?? 0,
                        maxScore: Double(doc["maxScore"] as? String ?? "0") ?? 0,
                        date: (doc["date"] as? Timestamp)?.dateValue() ?? Date()
                    )
                }
                
                let category = Category(
                    id: categoryId,
                    name: name,
                    weight: weight,
                    assignments: assignments
                )
                
                loadedCategories.append(category)
            }
            
            await MainActor.run {
                self.categories = loadedCategories
            }
            
        } catch {
            print(error.localizedDescription)
        }
    }
}
