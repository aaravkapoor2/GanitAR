

import SwiftUI
import RealityKit
let colorList = [SimpleMaterial.Color.red, SimpleMaterial.Color.orange, SimpleMaterial.Color.yellow, SimpleMaterial.Color.green, SimpleMaterial.Color.blue, SimpleMaterial.Color.purple]
let objList = ["Box", "Sphere", "Cone"]
struct RandomTopic: View {
    @State private var amountOfShapes = 1
    @State private var listOfShapes: [String] = []
    @State private var colorOfShapes: [SimpleMaterial.Color] = []
    @State private var response = ""
    @State private var limit = 7
    @State private var refreshContent = false
    @State private var showOverlay = true
    @State private var isCorrect: Bool = false
    
    init(){
        //MARK: BROKEN
        for _ in 0...amountOfShapes{
            listOfShapes.append(objList.randomElement()!)
            print("HELLLOOOOOOOOOOOOOOOOOOO")
        }
        for _ in 0...amountOfShapes{
            colorOfShapes.append(colorList.randomElement()!)
        }
        //MARK: END OF BROKEM
        print("\(listOfShapes)")
        
    }
    var body: some View{
        VStack{
            RealityView{ content in
                for i in 0...listOfShapes.count-1{
                    if listOfShapes[i]  == "Box"{
                        let entity1 = Entity()
                        let anchor = AnchorEntity(.plane(.any, classification: .any, minimumBounds: SIMD2<Float>(0.2,0.2)))
                        let obj1 = MeshResource.generateBox(size: 0.1, cornerRadius: 0.01)
                        let obj1Material = SimpleMaterial(color: colorOfShapes[i] , roughness: 0.01, isMetallic: true)
                        entity1.components.set(ModelComponent(mesh: obj1, materials: [obj1Material]))
                        entity1.position = [0.1+Float(i)*0.2,0.01,0]
                        anchor.addChild(entity1)
                        content.add(anchor)
                    }
                    else if listOfShapes[i]  == "Sphere"{
                        let entity1 = Entity()
                        let anchor = AnchorEntity(.plane(.any, classification: .any, minimumBounds: SIMD2<Float>(0.2,0.2)))
                        let obj1 = MeshResource.generateSphere(radius: 0.1)
                        let obj1Material = SimpleMaterial(color: colorOfShapes[i] , roughness: 0.01, isMetallic: true)
                        entity1.components.set(ModelComponent(mesh: obj1, materials: [obj1Material]))
                        entity1.position = [0.1+Float(i)*0.2,0.01,0]
                        anchor.addChild(entity1)
                        content.add(anchor)
                    }
                    else if listOfShapes[i]  == "Cone"{
                        let entity1 = Entity()
                        let anchor = AnchorEntity(.plane(.any, classification: .any, minimumBounds: SIMD2<Float>(0.2,0.2)))
                        let obj1 = MeshResource.generateCone(height: 0.1, radius: 0.1)
                        let obj1Material = SimpleMaterial(color: colorOfShapes[i] , roughness: 0.01, isMetallic: true)
                        entity1.components.set(ModelComponent(mesh: obj1, materials: [obj1Material]))
                        entity1.position = [0.1+Float(i)*0.2,0.01,0]
                        anchor.addChild(entity1)
                        content.add(anchor)
                    }
                    if isCorrect {
                    }
                    content.camera = .spatialTracking
                }
            } update: { content in
                print("in update")
                if refreshContent == true{
                    content.entities.removeAll()
                    if (listOfShapes.isEmpty==false){
                        for i in 0...listOfShapes.count-1{
                            if listOfShapes[i]  == "Box"{
                                let entity1 = Entity()
                                let anchor = AnchorEntity(.plane(.any, classification: .any, minimumBounds: SIMD2<Float>(0.2,0.2)))
                                let obj1 = MeshResource.generateBox(size: 0.1, cornerRadius: 0.01)
                                let obj1Material = SimpleMaterial(color: colorOfShapes[i] , roughness: 0.01, isMetallic: true)
                                entity1.components.set(ModelComponent(mesh: obj1, materials: [obj1Material]))
                                entity1.position = [0.1+Float(i)*0.2,0.01,0]
                                anchor.addChild(entity1)
                                content.add(anchor)
                            }
                            else if listOfShapes[i]  == "Sphere"{
                                let entity1 = Entity()
                                let anchor = AnchorEntity(.plane(.any, classification: .any, minimumBounds: SIMD2<Float>(0.2,0.2)))
                                let obj1 = MeshResource.generateSphere(radius: 0.1)
                                let obj1Material = SimpleMaterial(color: colorOfShapes[i] , roughness: 0.01, isMetallic: true)
                                entity1.components.set(ModelComponent(mesh: obj1, materials: [obj1Material]))
                                entity1.position = [0.1+Float(i)*0.2,0.01,0]
                                anchor.addChild(entity1)
                                content.add(anchor)
                            }
                            else if listOfShapes[i]  == "Cone"{
                                let entity1 = Entity()
                                let anchor = AnchorEntity(.plane(.any, classification: .any, minimumBounds: SIMD2<Float>(0.2,0.2)))
                                let obj1 = MeshResource.generateCone(height: 0.1, radius: 0.1)
                                let obj1Material = SimpleMaterial(color: colorOfShapes[i] , roughness: 0.01, isMetallic: true)
                                entity1.components.set(ModelComponent(mesh: obj1, materials: [obj1Material]))
                                entity1.position = [0.1+Float(i)*0.2,0.01,0]
                                anchor.addChild(entity1)
                                content.add(anchor)
                            }
                        }
                    }
 //                   refreshContent = false
 
                }

            }
            
            if showOverlay == true{
                VStack{
                    TextField("How many objects (any kind) do you see?", text: $response)
                    if response == ""{}
                    if let conv = Int(response){
                        if conv == (amountOfShapes + 1){
                            Text("Correct!")
                            
                            Button("Advance"){
                                limit += 1
                                //showOverlay = false
                                refreshContent = true
                                setup()
                                
                            }
                            //NavigationStack{
                            //    NavigationLink("Continue", destination: RandomTopic())
                            //}
                        }
                    }
                }
            }
        }
        .onAppear {
            setup()
        }
    }
    
    func setup() {
        amountOfShapes = Int.random(in: 1...limit)
        listOfShapes = []
        colorOfShapes = []
        for _ in 0...amountOfShapes{
            listOfShapes.append(objList.randomElement()!)
            colorOfShapes.append(colorList.randomElement()!)
        }
    }
}
struct RandomTopicOne: View {
    @State private var num1: Int = 0
    @State private var num2: Int = 0
    @State private var amountOfShapes = 1
    @State private var listOfShapes: [String] = []
    @State private var colorOfShapes: [SimpleMaterial.Color] = []
    @State private var listOfNums: [Int] = [1,2]
    @State private var response = ""
    @State private var limit = 7
    @State private var refreshContent = false
    @State private var isCorrect = false
    @State private var placementNum: Int = 0
    @State private var showOverlay = true
    init(){
        //MARK: BROKEN
        for _ in 0...amountOfShapes{
            listOfShapes.append(objList.randomElement()!)
        }
        for _ in 0...amountOfShapes{
            colorOfShapes.append(colorList.randomElement()!)
        }
        listOfNums.append(Int.random(in: 1...limit))
        listOfNums.append(Int.random(in: 1...limit))

        //MARK: END OF BROKEM
        print("\(listOfShapes)")
        
    }
    var body: some View{
        VStack{
            RealityView{ content in
                for i in 0...listOfNums.count-1{
                    if listOfShapes[i]  == "Box"{
                        for _ in 0...listOfNums[i]{
                            placementNum+=1
                            let entity1 = Entity()
                            let anchor = AnchorEntity(.plane(.any, classification: .any, minimumBounds: SIMD2<Float>(0.2,0.2)))
                            let obj1 = MeshResource.generateBox(size: 0.1, cornerRadius: 0.01)
                            let obj1Material = SimpleMaterial(color: colorOfShapes[i] , roughness: 0.01, isMetallic: true)
                            entity1.components.set(ModelComponent(mesh: obj1, materials: [obj1Material]))
                            entity1.position = [0.1+Float(placementNum)*0.2,0.01,0]
                            anchor.addChild(entity1)
                            content.add(anchor)
                        }
                    }
                    else if listOfShapes[i]  == "Sphere"{
                        for _ in 0...listOfNums[i]{
                            placementNum+=1

                            let entity1 = Entity()
                            let anchor = AnchorEntity(.plane(.any, classification: .any, minimumBounds: SIMD2<Float>(0.2,0.2)))
                            let obj1 = MeshResource.generateSphere(radius: 0.1)
                            let obj1Material = SimpleMaterial(color: colorOfShapes[i] , roughness: 0.01, isMetallic: true)
                            entity1.components.set(ModelComponent(mesh: obj1, materials: [obj1Material]))
                            entity1.position = [0.1+Float(placementNum)*0.2,0.01,0]
                            anchor.addChild(entity1)
                            content.add(anchor)
                        }
                    }
                    else if listOfShapes[i]  == "Cone"{
                        for _ in 0...listOfNums[i]{
                            placementNum+=1

                            let entity1 = Entity()
                            let anchor = AnchorEntity(.plane(.any, classification: .any, minimumBounds: SIMD2<Float>(0.2,0.2)))
                            let obj1 = MeshResource.generateCone(height: 0.1, radius: 0.1)
                            let obj1Material = SimpleMaterial(color: colorOfShapes[i] , roughness: 0.01, isMetallic: true)
                            entity1.components.set(ModelComponent(mesh: obj1, materials: [obj1Material]))
                            entity1.position = [0.1+Float(placementNum)*0.2,0.01,0]
                            anchor.addChild(entity1)
                            content.add(anchor)
                        }
                    }
                    if isCorrect {
                    }
                    content.camera = .spatialTracking
                }
                placementNum = 0
            } update: { content in
                print("in update")
                print("\(listOfNums) \(listOfShapes) ")
                if refreshContent == true{
                    content.entities.removeAll()
                    if (listOfShapes.isEmpty==false){
                        for i in 0...listOfNums.count-1{
                            if listOfShapes[i]  == "Box"{
                                placementNum+=1

                                for _ in 0...listOfNums[i]{
                                    let entity1 = Entity()
                                    let anchor = AnchorEntity(.plane(.any, classification: .any, minimumBounds: SIMD2<Float>(0.2,0.2)))
                                    let obj1 = MeshResource.generateBox(size: 0.1, cornerRadius: 0.01)
                                    let obj1Material = SimpleMaterial(color: colorOfShapes[i] , roughness: 0.01, isMetallic: true)
                                    entity1.components.set(ModelComponent(mesh: obj1, materials: [obj1Material]))
                                    entity1.position = [0.1+Float(placementNum)*0.2,0.01,0]
                                    anchor.addChild(entity1)
                                    content.add(anchor)
                                }
                            }
                            else if listOfShapes[i]  == "Sphere"{
                                placementNum+=1
                                for _ in 0...listOfNums[i]{
                                    let entity1 = Entity()
                                    let anchor = AnchorEntity(.plane(.any, classification: .any, minimumBounds: SIMD2<Float>(0.2,0.2)))
                                    let obj1 = MeshResource.generateSphere(radius: 0.1)
                                    let obj1Material = SimpleMaterial(color: colorOfShapes[i] , roughness: 0.01, isMetallic: true)
                                    entity1.components.set(ModelComponent(mesh: obj1, materials: [obj1Material]))
                                    entity1.position = [0.1+Float(placementNum)*0.2,0.01,0]
                                    anchor.addChild(entity1)
                                    content.add(anchor)
                                }
                            }
                            else if listOfShapes[i]  == "Cone"{
                                placementNum+=1
                                for _ in 0...listOfNums[i]{
                                    let entity1 = Entity()
                                    let anchor = AnchorEntity(.plane(.any, classification: .any, minimumBounds: SIMD2<Float>(0.2,0.2)))
                                    let obj1 = MeshResource.generateCone(height: 0.1, radius: 0.1)
                                    let obj1Material = SimpleMaterial(color: colorOfShapes[i] , roughness: 0.01, isMetallic: true)
                                    entity1.components.set(ModelComponent(mesh: obj1, materials: [obj1Material]))
                                    entity1.position = [0.1+Float(placementNum)*0.2,0.01,0]
                                    anchor.addChild(entity1)
                                    content.add(anchor)
                                }
                            }
                        }
                        placementNum = 0
                    }
 //                   refreshContent = false
 
                }

            }
            
            if showOverlay == true{
                VStack{
                    TextField("Combine the 2 types of objects together. If there is only on type of object, count how many objects are there", text: $response)
                    if response == ""{}
                    if let conv = Int(response){
                        Text("\(num1+num2)")
                        if conv == (num1+num2){
                            Text("Correct!")
                            Button("Advance"){
                                limit += 1
                                //showOverlay = false
                                refreshContent = true
                                setup()
                                
                            }
                            //NavigationStack{
                            //    NavigationLink("Continue", destination: RandomTopic())
                            //}
                        }
                    }
                }
            }
        }
        .onAppear {
            setup()
        }
    }
    
    func setup() {
        amountOfShapes = Int.random(in: 1...limit)
        listOfShapes = []
        listOfNums = []
        colorOfShapes = []
        num1 = Int.random(in: 1...limit)
        listOfNums.append(num1)
        listOfNums.append(num2)
        num2 = Int.random(in: 1...limit)
        for _ in 0...2{
            listOfShapes.append(objList.randomElement()!)
            colorOfShapes.append(colorList.randomElement()!)
        }
    }
}

struct SecondGame: View {
    @State private var response = ""
    var body: some View {
        VStack{
            RealityView { content in
                let entity1 = Entity()
                let obj1 = MeshResource.generateBox(size: 0.1, cornerRadius: 0.01)
                let obj1Material = SimpleMaterial(color: .red, roughness: 0.01, isMetallic: true)
                entity1.components.set(ModelComponent(mesh: obj1, materials: [obj1Material])) //For a simple material, the material must be in brackets
                entity1.position = [0.1,0.01,0] //3D SPACE
                let anchor = AnchorEntity(.plane(.any, classification: .any, minimumBounds: SIMD2<Float>(0.2,0.2)))
                anchor.addChild(entity1)
                let entity2 = Entity()
                let obj2 = MeshResource.generateBox(size: 0.11, cornerRadius: 0.01)
                let obj2Material = SimpleMaterial(color: .orange, isMetallic: true)
                entity2.components.set(ModelComponent(mesh: obj2, materials: [obj2Material]))
                entity2.position = [0.1,0.01,0.2]
                anchor.addChild(entity2)
                let entity3 = Entity()
                let obj3 = MeshResource.generateBox(size: 0.12, cornerRadius: 0.01)
                let obj3Material = SimpleMaterial(color: .yellow, isMetallic: true)
                entity3.components.set(ModelComponent(mesh: obj3, materials: [obj3Material]))
                entity3.position = [0.2, 0.01, 0.2]
                anchor.addChild(entity3)
                let entity4 = Entity()
                let obj4 = MeshResource.generateBox(size: 0.13, cornerRadius: 0.01)
                let obj4Material = SimpleMaterial(color: .green, isMetallic: true)
                entity4.components.set(ModelComponent(mesh: obj4, materials: [obj4Material]))
                anchor.addChild(entity4)
                content.add(anchor)
                content.camera = .spatialTracking
                
            }
        }
        VStack{
            TextField("How many boxes are there?", text: $response)
            if response == ""{}
            else {
                if response == "4"{
                    Text("Correct!")
                    //NavigationLink("Next", ThirdGame())
                }
            }
        }


    }
}
struct ContentView : View {
    @State private var response = ""
    @State private var game = 1
    var body: some View {
        if game == 1 {
            VStack{
                RealityView { content in
                    
                    //How to add a cube
                    //MARK: STEP 1: MAKE AN ENTITY AND OBJECT (MESH)
                    //let entity = Entity()
                    //let obj = MeshResource.generateBox(size: 0.1,
                    //                                   cornerRadius: 0.010)
                    //MARK: STEP 2: MAKE A MATERIAL FOR THE BOX TO USE:
                    //let objMaterial = SimpleMaterial(color: .red, roughness: 0.01, isMetallic: true)
                    //MARK: STEP 3: ADD COMPONENTS TO ENTITY AND DISPLAY
                    //entity.components.set(ModelComponent(mesh: obj, materials: [objMaterial])) //For a simple material, the material must be in brackets
                    //entity.position = [0.1,0.01,0] //3D SPACE
                    //MARK: STEP 4: MAKE ANCHOR AND ATTACH ANCHOR TO CONTENT
                    let anchor2 = AnchorEntity(.plane(.any, classification: .any, minimumBounds: SIMD2<Float>(0.2,0.2))) //SIMD2 contains 2 elements of the same type, and 0.2,0.2 initializes a vector to put on a space
                    //anchor2.addChild(entity)
                    let entity2 = Entity()
                    let obj2 = MeshResource.generateSphere(radius: 0.11)
                    let objMaterial2 = SimpleMaterial(color: .orange, roughness: 0.01, isMetallic: true)
                    entity2.components.set(ModelComponent(mesh: obj2, materials: [objMaterial2]))
                    entity2.position = [0,0.01,0]
                    anchor2.addChild(entity2)
                    let entity3 = Entity()
                    let circle3 = MeshResource.generateSphere(radius: 0.11)
                    let circleMaterial3 = SimpleMaterial(color: .blue, roughness: 0.01, isMetallic: true)
                    entity3.components.set(ModelComponent(mesh: circle3, materials: [circleMaterial3]))
                    entity3.position = [0.0,0.01,0.2]
                    anchor2.addChild(entity3)
                    content.add(anchor2)
                    content.camera = .spatialTracking
                    
                }
                .edgesIgnoringSafeArea(.all)
            }
            VStack{
                TextField("How many spheres are there?", text: $response)
                if response == ""{}
                else{
                    if response == "2"{
                        Text("Correct!")
                        Button("Next"){
                            game += 1
                            response = ""
                        }
                    }
                }
            }
            
        }
        if game == 2{
            VStack{
                RealityView { content in
                    let entity1 = Entity()
                    let obj1 = MeshResource.generateBox(size: 0.1, cornerRadius: 0.01)
                    let obj1Material = SimpleMaterial(color: .red, roughness: 0.01, isMetallic: true)
                    entity1.components.set(ModelComponent(mesh: obj1, materials: [obj1Material])) //For a simple material, the material must be in brackets
                    entity1.position = [0.1,0.01,0] //3D SPACE
                    let anchor = AnchorEntity(.plane(.any, classification: .any, minimumBounds: SIMD2<Float>(0.2,0.2)))
                    anchor.addChild(entity1)
                    let entity2 = Entity()
                    let obj2 = MeshResource.generateBox(size: 0.11, cornerRadius: 0.01)
                    let obj2Material = SimpleMaterial(color: .orange, isMetallic: true)
                    entity2.components.set(ModelComponent(mesh: obj2, materials: [obj2Material]))
                    entity2.position = [0.1,0.01,0.2]
                    anchor.addChild(entity2)
                    let entity3 = Entity()
                    let obj3 = MeshResource.generateBox(size: 0.12, cornerRadius: 0.01)
                    let obj3Material = SimpleMaterial(color: .yellow, isMetallic: true)
                    entity3.components.set(ModelComponent(mesh: obj3, materials: [obj3Material]))
                    entity3.position = [0.2, 0.01, 0.2]
                    anchor.addChild(entity3)
                    let entity4 = Entity()
                    let obj4 = MeshResource.generateBox(size: 0.13, cornerRadius: 0.01)
                    let obj4Material = SimpleMaterial(color: .green, isMetallic: true)
                    entity4.components.set(ModelComponent(mesh: obj4, materials: [obj4Material]))
                    anchor.addChild(entity4)
                    content.add(anchor)
                    content.camera = .spatialTracking
                    
                }
            }
            VStack{
                TextField("How many boxes are there?", text: $response)
                if response == ""{}
                else {
                    if response == "4"{
                        Text("Correct!")
                        Button("Next"){
                            game += 1
                            response = ""
                        }
                    }
                }
            }
        }
        else if game == 3{
            VStack{
                RealityView{ content in
                    let entity1 = Entity()
                    let obj1 = MeshResource.generateSphere(radius: 0.01)
                    let obj1Material = SimpleMaterial(color: .red, isMetallic: true)
                    entity1.components.set(ModelComponent(mesh: obj1, materials: [obj1Material]))
                    entity1.position = [0.1,0.01,0.1]
                    let anchor = AnchorEntity(.plane(.any, classification: .any, minimumBounds: SIMD2<Float>(0.2,0.2)))
                    anchor.addChild(entity1)
                    let entity2 = Entity()
                    let obj2 = MeshResource.generateBox(size: 0.11, cornerRadius: 0.01)
                    let obj2Material = SimpleMaterial(color: .systemTeal, isMetallic: false)
                    entity2.components.set(ModelComponent(mesh:obj2, materials: [obj2Material]))
                    entity2.position = [0.165,0.01,0.1]
                    anchor.addChild(entity2)
                    content.add(anchor)
                    content.camera = .spatialTracking
                    
                    
                    
                    
                    
                    
                    }
            }
        }
        
    }
}

#Preview {
    RandomTopicOne()
}

