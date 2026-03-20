import FirebaseAuth
import FirebaseFirestore
import Combine


var appViewModel: AppViewModel = appViewModel
let db = Firestore.firestore()


func login(_ email: String, _ password: String) async throws{
    try await Auth.auth()
        .signIn(withEmail: email, password: password)
}


func register(_ email: String, _ password: String, _ firstName: String, _ lastName: String) async throws {
    
    let result = try await Auth.auth().createUser(withEmail: email, password: password)
    
    let uid = result.user.uid
    
    try await db.collection("users")
        .document(uid)
        .setData([
            "firstName": firstName,
            "lastName": lastName,
            "gradeLevel": 9,
            "schoolLevel": "high",
            "targetGPA": 4.0,
            "createdAt": Timestamp(),
            "subscriptionStatus": "free"
        ])
}


func addNewCourse(course courseName: String, classCredits credits: Double, targetGPA target: Double) async throws{
    
    guard let uid = Auth.auth().currentUser?.uid else { return }
    
    let subjectsRef = db.collection("users")
            .document(uid)
            .collection("subjects")
        
        let snapshot = try await subjectsRef
            .whereField("name", isEqualTo: courseName)
            .getDocuments()
        
        if !snapshot.documents.isEmpty {
            print("Course already exists")
            return
        }
        
        try await subjectsRef.addDocument(data: [
            "name": courseName,
            "credit": credits,
            "targetGPA": target,
            "createdAt": Timestamp()
        ])
    
    print("course: \(courseName) added successfully")
}


func setNames(firsName fName: String, lastName lName: String) async throws{
    
    guard let uid = Auth.auth().currentUser?.uid else { return }
    
    let userRef = Firestore.firestore()
        .collection("users")
        .document(uid)
    
    var dataToUpDate: [String: Any] = [:]
    
    dataToUpDate["firstName"] = fName
    dataToUpDate["lastName"] = lName
    
    if !dataToUpDate.isEmpty{
        try await userRef.updateData(dataToUpDate)
        print("Name updated")
    }
}


struct Course: Identifiable, Codable {
    @DocumentID var id: String?
    var name: String
    var credit: Double
    var grade: String?
    var gradePercentage: String? 
}


func getName() async throws -> String {
    guard let uid = Auth.auth().currentUser?.uid else { return "Student"}
    var output: String = "Student"
    
    do {
        let snapshot = try await Firestore.firestore()
            .collection("users")
            .document(uid)
            .getDocument()
        
        if let data = snapshot.data(),
           let firstName = data["firstName"] as? String, let lastName = data["lastName"] as? String {
            
            output = firstName + " " + lastName
           output = "\(firstName) \(lastName)"
        }
        
    } catch {
        print(error.localizedDescription)
        output = "Student"
    }
    
    return output
}


func getEducationLevel() async throws -> String {
    
    var output: String = "None"
    guard let uid = Auth.auth().currentUser?.uid else { return "None"}
    
    do{
        let snapshot = try await db.collection("users")
            .document(uid)
            .getDocument()
        
        if let data = snapshot.data(),
           let educationLevel = data["schoolLevel"] as? String {
            output = educationLevel
        }
    } catch{
        print(error.localizedDescription)
        output = "None"
    }
    
    return output
}


func getNameText() -> String {
    var name = "Student"
    
    Task{
        do{
           name =  try await getName()
        } catch {
            
        }
    }
    return name
}


func setAcademicYear(academicYear year: String) async throws {
    guard let uid = Auth.auth().currentUser?.uid else { return }
    
    do{
        try await db.collection("users")
            .document(uid)
            .updateData(["gradeLevel": year])
            
        print("Updated Academic Year")
    } catch {
        print(error.localizedDescription)
    }
}


func setGPATarget(gpaTarget target: Double) async throws {
    
    guard let uid = Auth.auth().currentUser?.uid else { return }
    
    do{
        
        try await db.collection("users")
            .document(uid)
            .updateData(["targetGPA" : target])
        
        print("GPA target updated: \(target)")
    } catch {
        print(error.localizedDescription)
    }
}


func getGPATarget() async throws -> String {
    
    guard let uid = Auth.auth().currentUser?.uid else { return "" }
    var output: String = ""
    
    do {
        let snapShot = try await db.collection("users")
            .document(uid)
            .getDocument()
        
        if let data = snapShot.data(), let targetGPA = data["targetGPA"] as? String {
                output = targetGPA
        }
    } catch{
        print(error.localizedDescription)
    }
    
    return output
}


func addNewTypeOfWork(workName title: String, courseName course: String, score grade: String, maxScore max: String, _ typeOfwork: String, _ weight: String) async throws {
    guard let uid = Auth.auth().currentUser?.uid else { return }
    
    do{
        let subjectSnapshot = try await db.collection("users")
                    .document(uid)
                    .collection("subjects")
                    .whereField("name", isEqualTo: course)
                    .getDocuments()
                
                guard let subjectDoc = subjectSnapshot.documents.first else {
                    print("Subject not found")
                    return
                }
                
                let subjectId = subjectDoc.documentID
                
                // 2️⃣ ссылка на категорию
                let categoryRef = db.collection("users")
                    .document(uid)
                    .collection("subjects")
                    .document(subjectId)
                    .collection("categories")
                    .document(typeOfwork)
                
                // создаст категорию если её нет
                try await categoryRef.setData([
                    "name": typeOfwork,
                    "weight": weight
                ], merge: true)
                
                // 3️⃣ добавить assignment
                try await categoryRef
                    .collection("assignments")
                    .addDocument(data: [
                        "title": title,
                        "score": grade,
                        "maxScore": max,
                        "date": Timestamp()
                    ])
                
        
        print("new item added")
    } catch {
        print(error.localizedDescription)
    }
}


func deleteGrade(workName name: String, typeOfWork type: String, subjectId: String) async throws {
    
    guard let uid = Auth.auth().currentUser?.uid else { return }
    
    do {
        let assignmentsRef = db.collection("users")
            .document(uid)
            .collection("subjects")
            .document(subjectId)
            .collection("categories")
            .document(type)
            .collection("assignments")
        
        let assignmentSnapshot = try await assignmentsRef
            .whereField("title", isEqualTo: name)
            .getDocuments()
        
        guard let assignmentDoc = assignmentSnapshot.documents.first else {
            print("Assignment not found")
            return
        }
        
        try await assignmentDoc.reference.delete()
        
        print("Assignment deleted")
        
    } catch {
        print(error.localizedDescription)
    }
}


func editCourseInformation(courseID courseId: String, courseName name: String, courseCredits credits: String) async throws {
    
    guard let uid = Auth.auth().currentUser?.uid else { return }
    
    do{
        
        let coursesRef = db.collection("users")
            .document(uid)
            .collection("subjects")
        
        if !credits.isEmpty {
            try await coursesRef.document(courseId).updateData(["credit": Double(credits) ?? 3.0])
        }
        
        if !name.isEmpty {
            try await coursesRef.document(courseId).updateData(["name": name])
        }
        
        print("Data updated")
    } catch {
        print(error.localizedDescription)
    }
}


func deleteCourse(courseID id: String) async throws {
    
    guard let uid = Auth.auth().currentUser?.uid else { return }
    
    do{
        
        let coursesRef = db.collection("users")
            .document(uid)
            .collection("subjects")
        
        try await coursesRef.document(id).delete()
        
        print("Course deleted")
    } catch {
        print(error.localizedDescription)
    }
}


func getSubscriptionStatus() async throws -> String {
    
    guard let uid = Auth.auth().currentUser?.uid else { return "Not logged in" }
    var output = ""
    
    do{
        
        let userRef = db.collection("users").document(uid)
        let userData = try await userRef.getDocument()
        
        if let isSubscribed = userData.data()?["pro"] as? Bool, isSubscribed {
            output = "Pro Member"
        } else {
            output = "Free"
        }
    } catch{
        
        print(error.localizedDescription)
    }
    
    return output
}
