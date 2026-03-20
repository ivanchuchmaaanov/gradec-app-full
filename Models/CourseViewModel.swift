import Foundation
import FirebaseFirestore
import FirebaseAuth
import Combine

class CoursesViewModel: ObservableObject {
    @Published var courses: [Course] = []
    
    private let db = Firestore.firestore()
    private var listener: ListenerRegistration?
    
    func fetchCourses() {
        guard let uid = Auth.auth().currentUser?.uid else { return }
        
        listener?.remove() // 🔹 чтобы не было дублирующихся listeners
        
        listener = db.collection("users")
            .document(uid)
            .collection("subjects")
            .order(by: "createdAt", descending: false)
            .addSnapshotListener { [weak self] snapshot, error in
                
                if let error = error {
                    print("❌ Firestore error:", error.localizedDescription)
                    return
                }
                
                guard let documents = snapshot?.documents else {
                    print("⚠️ No documents")
                    self?.courses = []
                    return
                }
                
                print("📦 Documents count:", documents.count)
                
                var validCourses: [Course] = []
                
                for doc in documents {
                    do {
                        var course = try doc.data(as: Course.self)
                        course.id = doc.documentID
                        validCourses.append(course)
                        
                    } catch {
                        print("❌ DECODING ERROR:", error)
                        print("📦 RAW DATA:", doc.data())
                    }
                }
                
                DispatchQueue.main.async {
                    self?.courses = validCourses
                }
            }
    }
    
    func stopListening() {
        listener?.remove()
        listener = nil
    }
}
