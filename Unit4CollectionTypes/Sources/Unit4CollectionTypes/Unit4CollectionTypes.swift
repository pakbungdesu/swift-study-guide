// The Swift Programming Language
// https://docs.swift.org/swift-book

@main
struct Unit4CollectionTypes {
    static func main() {
        print("============= Array =============\n")

        var ninjaHeights1: [Int] = []
        var ninjaHeights2 = [Int]()
        print(ninjaHeights1 == ninjaHeights2) // true
        print(ninjaHeights1.isEmpty, ninjaHeights2.isEmpty) // true true

        // ERROR: Index out of range
        // ninjaHeights1[0] = 149
        // print(ninjaHeights1)

        var ninjaTeam7: [String] = ["Naruto", "Sasuke", "Sakura"]
        print(type(of:ninjaHeights1), type(of:ninjaTeam7)) // Array<Int> Array<String>
        print(ninjaTeam7) // ["Naruto", "Sasuke", "Sakura"]

        var arrayKakashi: [String] = ["Kakashi"]
        ninjaTeam7 += arrayKakashi
        print(ninjaTeam7) // ["Naruto", "Sasuke", "Sakura", "Kakashi"]

        let emptyArrayString: [String] = []
        ninjaTeam7 += emptyArrayString
        print(ninjaTeam7) // ["Naruto", "Sasuke", "Sakura", "Kakashi"]

        ninjaTeam7.append("Sai")
        print(ninjaTeam7) // ["Naruto", "Sasuke", "Sakura", "Kakashi", "Sai"]

        ninjaTeam7.append("Kakashi")
        print(ninjaTeam7)
        // ["Naruto", "Sasuke", "Sakura", "Kakashi", "Sai", "Kakashi"]

        print(ninjaTeam7.count) // 6
        // ERROR: Index out of range
        // print(ninjaTeam7[-1])

        // Can perform calculation in []
        print(ninjaTeam7[ninjaTeam7.count - 1]) // Kakashi
        var lastIndex = ninjaTeam7.count - 1
        print("lastIndex", lastIndex) // 5
        ninjaTeam7[lastIndex] = "Minato"
        print(ninjaTeam7)
        // ["Naruto", "Sasuke", "Sakura", "Kakashi", "Sai", "Minato"]

        // ERROR: Index out of range
        // var appendIndex = ninjaTeam7.count
        // ninjaTeam7[appendIndex] = "Tsunade"
        // print(ninjaTeam7)

        ninjaTeam7.insert("Jiraiya", at: lastIndex)
        print(ninjaTeam7)
        // ["Naruto", "Sasuke", "Sakura", "Kakashi", "Sai", "Jiraiya", "Minato"]

        // ERROR: incorrect labels for candidate (have: '(_:before:)', expected: '(_:at:)')
        // ninjaTeam7.insert("Orojimaru", before: 0)
        // print(ninjaTeam7)

        print("\n--- removeLast ---")
        var lastNinja = ninjaTeam7.removeLast()
        print("lastNinja:", lastNinja)
        print(ninjaTeam7)

        print("\n--- removeFirst ---")
        var firstNinja = ninjaTeam7.removeFirst()
        print("firstNinja:", firstNinja)
        print(ninjaTeam7, terminator:"\n\n")

        var shadowClones = Array(repeating: "Naruto", count: 3)
        print("shadowClones:", shadowClones) // ["Naruto", "Naruto", "Naruto"]

        // Replacing a range of elements at once
        shadowClones[1...2] = ["Boruto", "Himawari"]
        print("Replaced range:", shadowClones) // ["Naruto", "Boruto", "Himawari"]

        let removedMember = ninjaTeam7.remove(at: 4)
        print("Removed:", removedMember) // Jiraiya
        print(ninjaTeam7)

        print("\n--- Team 7 Roster ---")
        for (index, ninja) in ninjaTeam7.enumerated() {
            print("Slot \(index + 1): \(ninja)")
        }

        ninjaHeights1 = Array(repeating: 175, count: 3)
        print(ninjaHeights1) // [175, 175, 175]
        ninjaHeights2 = Array(repeating: 160, count: 3)
        var testHeight = ninjaHeights1 + ninjaHeights2
        print(testHeight) // [175, 175, 175, 160, 160, 160]

        testHeight.append(190)
        testHeight += [178, 165, 187, 190, 166, 168, 177, 172]
        print(testHeight)
        /*
        [175, 175, 175, 160, 160, 160, 190, 178, 165, 187, 190, 166, 168, 177, 172]
        */

        var total = 0, count = 0
        for height in testHeight {
        total += height
        count += 1
        }

        print("Total: \(total), Count: \(count)") // Total: 2598, Count: 15
        print("Average: \(total/count)") // 173

        print(Double(total)) // 2598.0
        print(Double(count)) // 15.0

        var avg = Double(total) / Double(count)
        print("Average: \(avg)") // 173.2

        var anbuRoster: [String?] = ["Itachi", nil, "Kakashi", "Yamato", nil]
        print("anbuRoster count:", anbuRoster.count) // 5 

        print("Slot 0:", anbuRoster[0]) // Optional("Itachi")
        print("Slot 1:", anbuRoster[1]) // nil

        anbuRoster[1] = "Sai"
        anbuRoster[3] = nil
        print("Updated roster:", anbuRoster)
        // [Optional("Itachi"), Optional("Sai"), Optional("Kakashi"), nil, nil]

        print("\n--- Active Agents Only ---")
        for ninja in anbuRoster {
            print("Agent on duty: \(ninja ?? nil)")
        /*
        Agent on duty: Optional("Itachi")
        Agent on duty: Optional("Sai")
        Agent on duty: Optional("Kakashi")
        Agent on duty: nil
        Agent on duty: nil
        */
        }

        // ERROR: binary operator '-' cannot be applied to two '[Int]' operands
        // testHeight = testHeight - ninjaHeights1

        // let randomThreeDoubles = Array(repeating: 0.0, count: 3)
        // ERROR: binary operator '+=' cannot be applied to operands of type '[Int]' and '[Double]'
        // testHeight += randomThreeDoubles

        print("\n============= Dictionary =============\n")

        var emptyStats: [String: Int] = [:]
        var emptyStats2 = [String: Int]()
        print("Empty check:", emptyStats == emptyStats2, emptyStats.isEmpty) // true true

        var chakraLevels = [
            "Naruto": 9500,
            "Sasuke": 9200,
            "Sakura": 7800,
            "Kakashi": 8400,
        ]

        print(chakraLevels)
        // ["Naruto": 9500, "Sasuke": 9200, "Kakashi": 8400, "Sakura": 7800]

        print("type(of: chakraLevels):", type(of: chakraLevels)) // Dictionary<String, Int>
        print("Count:", chakraLevels.count) // 4

        chakraLevels["Rock Lee"] = 8100
        chakraLevels["Naruto"] = 10000

        print(chakraLevels)
        // ["Sasuke": 9200, "Kakashi": 8400, "Sakura": 7800, "Naruto": 10000, "Rock Lee": 8100]

        print("\n--- test Sakura ---")
        print(chakraLevels["Sakura"]) // Optional(7800)

        // ERROR: value of optional type 'Int?' must be unwrapped to a value of type 'Int'
        // chakraLevels["Sakura"] += 500
        // print(chakraLevels)

        chakraLevels["Sakura"]? += 500
        print(chakraLevels)

        if let oldSasukeChakra = chakraLevels.updateValue(9800, forKey: "Sasuke") {
            print("oldSasukeChakra & chakraLevels['Sasuke']", oldSasukeChakra, chakraLevels["Sasuke"])
        // oldSasukeChakra & chakraLevels['Sasuke'] 9200 Optional(9800)
        }

        let oldItachiChakra = chakraLevels.updateValue(9600, forKey: "Itachi")
        print("oldItachiChakra (new key):", oldItachiChakra as Any) // nil

        print(chakraLevels)
        // ["Rock Lee": 8100, "Sasuke": 9800, "Sakura": 8300, "Kakashi": 8400, "Naruto": 10000, "Itachi": 9600]

        if let kakashiChakra = chakraLevels["Kakashi"] {
            print("Kakashi's chakra:", kakashiChakra) // 8400
        }

        print("\nTry adding a key that deosn't exist")
        print("chakraLevels[\"Tenten\"]", chakraLevels["Tenten"]) // nil

        if var tentenChakra = chakraLevels["Tenten"] {
        print("Found Tenten")
        } else {
        chakraLevels["Tenten"] = 5000
        }

        print(chakraLevels)
        /*
        ["Sasuke": 9800, "Naruto": 10000, "Tenten": 5000, "Itachi": 9600, "Rock Lee": 8100, "Sakura": 8300, "Kakashi": 8400]
        */

        print("\nShorter way, but it did not add in chakraLevels")
        let temariChakra = chakraLevels["Temari", default: 7000]
        print("temariChakra:", temariChakra) // 7000
        print(chakraLevels)
        // ["Rock Lee": 8100, "Kakashi": 8400, "Sakura": 8300, "Itachi": 9600, "Naruto": 10000, "Sasuke": 9800, "Tenten": 5000]

        print("\nRemove Rock Lee")
        chakraLevels["Rock Lee"] = nil // Removes "Rock Lee"
        print(chakraLevels)
        // ["Kakashi": 8400, "Sakura": 8300, "Itachi": 9600, "Naruto": 10000, "Sasuke": 9800, "Tenten": 5000]

        print("\nRemove Itachi")
        if let removedValue = chakraLevels.removeValue(forKey: "Itachi") {
            print("Removed Itachi with chakra:", removedValue) // 9600
        }

        print(chakraLevels)
        // ["Kakashi": 8400, "Sakura": 8300, "Naruto": 10000, "Tenten": 5000, "Sasuke": 9800]

        print("Remove Itachi again:", chakraLevels.removeValue(forKey: "Itachi")) // nil

        print("\n--- Sorted by Ninja Name ---")
        for ninja in chakraLevels.keys.sorted() {
            print("\(ninja): \(chakraLevels[ninja]!)")
        /*
        Kakashi: 8400
        Naruto: 10000
        Sakura: 8300
        Sasuke: 9800
        Tenten: 5000
        */
        }

        let ninjaNames: [String] = Array(chakraLevels.keys)
        let allChakraValues: [Int] = [Int](chakraLevels.values)

        print(ninjaNames) // ["Sasuke", "Naruto", "Kakashi", "Sakura", "Tenten"]
        print(allChakraValues) // [9800, 10000, 8400, 8300, 5000]
        print(ninjaNames.count == allChakraValues.count) // true

        // Try nil key
        // ERROR: 'nil' is not compatible with expected argument type 'String'
        // chakraLevels[nil] = 10000
        // print(chakraLevels)

        // ERROR: variable 'chakraLevels2' passed by reference before being initialized
        // var chakraLevels2: [String?: Int]
        // chakraLevels2[nil] = 10000
        // print(chakraLevels2)

        print("\n--- Test Optional in Dictionary ---")

        var chakraLevels2: [String?: Int] = [
        "Obito": 12000,
        nil: 100000
        ]
        print(chakraLevels2)

        // Rename "Obito" -> "Tobi"
        if let obitoChakra = chakraLevels2.removeValue(forKey: "Obito") {
            chakraLevels2["Tobi"] = obitoChakra
        }
        print("After renaming Obito -> Tobi:", chakraLevels2)
        // [Optional("Tobi"): 12000, nil: 100000]

        // Rename the `nil` key -> "Kaguya"
        if let unknownChakra = chakraLevels2.removeValue(forKey: nil) {
            chakraLevels2["Kaguya"] = unknownChakra
        }
        print("After renaming nil -> Kaguya:", chakraLevels2)
        // [Optional("Tobi"): 12000, Optional("Kaguya"): 100000]

        var mysteryNinjaChakra: [String?: Int?] = [
            "Obito": 12000,
            "Zetsu": nil,
            nil: 100000
        ]

        print(mysteryNinjaChakra)
        /*
        [Optional("Obito"): Optional(12000), Optional("Zetsu"): nil, nil: Optional(100000)]
        */
        print(mysteryNinjaChakra["Obito"]) // Optional(Optional(12000))
        print(mysteryNinjaChakra["Zetsu"]) // Optional(nil)
        print(mysteryNinjaChakra[nil]) // Optional(Optional(100000))

        // ERROR: value of optional type 'Int??' must be unwrapped to a value of type 'Int?'
        // let obitoChakra: Int? = mysteryNinjaChakra["Obito"]
        // print("obitoChakra:", obitoChakra)

        let obitoChakra: Int?? = mysteryNinjaChakra["Obito"]
        print("obitoChakra1:", obitoChakra) // Optional(Optional(12000))
        print("obitoChakra2:", obitoChakra!) // Optional(12000)
        print("obitoChakra3:", obitoChakra!!) // 12000

        if let obitoChakra = mysteryNinjaChakra["Obito"] {
        print("Obito Chakra in if: \(obitoChakra)") // Optional(12000)
        }

        mysteryNinjaChakra["Orochimaru"] = Int?(nil)
        print("After Int?(nil), count:", mysteryNinjaChakra.count) // 4

        print("\n--- Test Array as Dictionary's values ---")
        var villageTeams: [String?: [String]] = [
            "Konoha": ["Naruto", "Sasuke", "Sakura"],
            "Suna": ["Gaara", "Temari", "Kankuro"],
            nil: ["Itachi", "Kisame", "Pain"]
        ]

        print("Count of keys:", villageTeams.count) // 3

        print(villageTeams["Konoha"]) // Optional(["Naruto", "Sasuke", "Sakura"])
        print(villageTeams["Konoha"]!) // ["Naruto", "Sasuke", "Sakura"]

        // ERROR: '[String]?' must be unwrapped to refer to member 'append' of wrapped base type '[String]'
        //villageTeams["Konoha"].append("Sai")

        villageTeams["Konoha"]!.append("Sai")
        villageTeams[nil]?.append("Konan")

        villageTeams["HiddenRain"]?.append("Nagato") // no crash.
        // ERROR: Unexpectedly found nil while unwrapping an Optional value
        // villageTeams["HiddenRain"]!.append("Nagato")

        print("Konoha team:", villageTeams["Konoha"] ?? [])
        // ["Naruto", "Sasuke", "Sakura", "Sai"]
        print("Rogue ninjas (nil key):", villageTeams[nil] ?? [])
        // ["Itachi", "Kisame", "Pain", "Konan"]

        villageTeams["Kumo"] = ["Killer Bee", "Darui"]
        villageTeams["Kiri", default: []].append("Zabuza")
        print("Kiri team:", villageTeams["Kiri"]!) // ["Zabuza"]

        print("\n--- All Teams Roster ---")
        for (village, members) in villageTeams {
            let villageName = village ?? "Rogue / Unknown Village (nil)"
            print(villageName)
            
            for member in members {
            print(member, terminator:",")
            }
            print("\n---")
        }


        print("\n============= Set =============\n")

        var rogueNinjas1: Set<String> = []
        var rogueNinjas2 = Set<String>()
        print("Empty check:", rogueNinjas1 == rogueNinjas2, rogueNinjas1.isEmpty) 

        // Must explicitly write 'Set', otherwise Swift infers an `Array`
        var akatsuki: Set<String> = ["Itachi", "Kisame", "Pain", "Konan"]
        print("type(of: akatsuki):", type(of: akatsuki)) // Set<String>
        print("Count:", akatsuki.count) // 4

        // No duplicates allowed
        akatsuki.insert("Deidara")
        let duplicateResult = akatsuki.insert("Itachi") // Ignored
        print("Inserted Itachi again?:", duplicateResult.inserted) // false
        print("Akatsuki count:", akatsuki.count) // 5

        // ERROR: Cannot subscript a value of type 'Set<String>' with an argument of type 'Int'
        // print(akatsuki[0])

        // 3. Checking Membership & Removal
        print("Contains Pain?:", akatsuki.contains("Pain")) // true

        if let removedMember = akatsuki.remove("Kisame") {
            print("Removed from Akatsuki:", removedMember) // Kisame
        }
        print("Remove Kisame again:", akatsuki.remove("Kisame")) // nil

        print("\n--- Sorted Akatsuki ---")
        for member in akatsuki.sorted() {
            print(member, terminator:", ")
        // Deidara, Itachi, Konan, Pain,
        }

        print("\n--- Not Sorted Akatsuki ---")
        for member in akatsuki {
            print(member, terminator:", ")
        // Konan, Itachi, Pain, Deidara, 
        }

        print("\n--- Not Sorted Akatsuki ---")
        for member in akatsuki {
            print(member, terminator:", ")
        // Konan, Itachi, Pain, Deidara, 
        }

        print()

        let konohaNinjas: Set<String> = ["Naruto", "Sasuke", "Sakura", "Kakashi", "Itachi"]
        let sharinganUsers: Set<String> = ["Sasuke", "Kakashi", "Itachi", "Obito", "Madara"]

        print("Konoha Sharingan users:", konohaNinjas.intersection(sharinganUsers))
        // ["Sasuke", "Kakashi", "Itachi"]

        print("All combined:", konohaNinjas.union(sharinganUsers))
        // ["Sakura", "Obito", "Madara", "Sasuke", "Itachi", "Naruto", "Kakashi"]

        print("Konoha without Sharingan:", konohaNinjas.subtracting(sharinganUsers))
        // ["Naruto", "Sakura"]

        print("Exclusive to one group:", konohaNinjas.symmetricDifference(sharinganUsers))
        // ["Naruto", "Sakura", "Obito", "Madara"]

        let team7: Set<String> = ["Naruto", "Sasuke", "Sakura"]
        let uchihaClan: Set<String> = ["Sasuke", "Itachi", "Obito", "Madara"]

        print("Team 7 is subset of Konoha?:", team7.isSubset(of: konohaNinjas)) // true
        print("Konoha is superset of Team 7?:", konohaNinjas.isSuperset(of: team7)) // true
        print("Team 7 & Akatsuki is disjoint?:", team7.isDisjoint(with: akatsuki)) // true
        print("Uchiha & Sharingan is disjoint?:", uchihaClan.isDisjoint(with: sharinganUsers)) // true

        let shadowCloneSummons = ["Naruto", "Naruto", "Gamabunta", "Naruto", "Gamabunta"]
        print("shadowCloneSummons:", shadowCloneSummons)
        let uniqueSummons = Set(shadowCloneSummons)
        print("Unique summons:", uniqueSummons)
        let backToArray = Array(uniqueSummons)
        print("Back to Array:", backToArray)

        var mysteriousEntities: Set<String?> = ["Zetsu", nil, "Kaguya", nil]
        print("Optional Set count:", mysteriousEntities.count) // 3
        print("Contains nil?:", mysteriousEntities.contains(nil)) // true

        print("\n============= Contains & Sort / Sorted =============\n")

        print("ninjaTeam7:", ninjaTeam7) // ["Sasuke", "Sakura", "Kakashi", "Sai"]
        print("Contains Sasuke?:", ninjaTeam7.contains("Sasuke")) // true
        print("Contains Madara?:", ninjaTeam7.contains("Madara")) // false

        print("anbuRoster", anbuRoster)
        // anbuRoster [Optional("Itachi"), Optional("Sai"), Optional("Kakashi"), nil, nil]
        print("anbuRoster contains nil?:", anbuRoster.contains(nil)) // true
        print("anbuRoster contains Sai?:", anbuRoster.contains("Sai")) // true

        let sortedTeam = ninjaTeam7.sorted()
        print("sortedTeam (new):", sortedTeam) // ["Kakashi", "Sai", "Sakura", "Sasuke"]
        print("ninjaTeam7 (unchanged):", ninjaTeam7) // ["Sasuke", "Sakura", "Kakashi", "Sai"]

        // ERROR: cannot use mutating member on immutable value: 'sortedTeam' is a 'let' constant
        // sortedTeam.sort()
        // print("sortedTeam (new):", sortedTeam)

        print("testHeight", testHeight)
        /*
        [175, 175, 175, 160, 160, 160, 190, 178, 165, 187, 190, 166, 168, 177, 172]
        */

        testHeight.sorted()
        print("testHeight", testHeight)
        /*
        [175, 175, 175, 160, 160, 160, 190, 178, 165, 187, 190, 166, 168, 177, 172]
        */

        var newTestHeights = testHeight.sorted()
        print("newTestHeights", newTestHeights)
        /*
        newTestHeights [160, 160, 160, 165, 166, 168, 172, 175, 175, 175, 177, 178, 187, 190, 190]
        */

        // sorted -> return new

        var mutableHeights = testHeight
        mutableHeights += [120, 150, 155, 152, 156]
        print("mutableHeights:", mutableHeights)
        mutableHeights.sort()
        print("mutableHeights:", mutableHeights)

        mutableHeights += [149, 159, 169, 179]
        var mutableHeights2 = mutableHeights.sort()
        print("mutableHeights2:", mutableHeights2) // ()
        print("mutableHeights:", mutableHeights)
        /*
        [120, 149, 150, 152, 155, 156, 159, 160, 160, 160, 165, 166, 168, 169, 172, 175, 175, 175, 177, 178, 179, 187, 190, 190]
        */

        // sort -> in place, return nothing
        // sorted -> not in place, return the new one

        // ERROR: Cannot sort an Array of Optionals directly without a custom closure ('String?' does not conform to 'Comparable')
        // print(anbuRoster.sorted())

        // Dictionary: contains(where:) & sorted(by:)
        print("\n--- Dictionary contains & sorted ---")
        print("Keys contain Naruto?:", chakraLevels.keys.contains("Naruto")) // true
        print("Values contain 8300?:", chakraLevels.values.contains(8300)) // true

        // ERROR: Value of type '[String : Int]' has no member 'sort'
        // chakraLevels.sort()

        // Set: contains & sorted()
        print("\n--- Set contains & sorted ---")
        let sortedAkatsuki = akatsuki.sorted()
        print("type(of: sortedAkatsuki):", type(of: sortedAkatsuki)) // Array<String>
        print("sortedAkatsuki:", sortedAkatsuki)
        // ["Deidara", "Itachi", "Konan", "Pain"]
        print("akatsuki:", akatsuki)
        // ["Deidara", "Konan", "Pain", "Itachi"]

        // ERROR: Value of type 'Set<String>' has no member 'sort'
        // akatsuki.sort()
    }
}
