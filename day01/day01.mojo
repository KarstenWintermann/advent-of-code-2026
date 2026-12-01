def main() raises:
    var occurrences = Dict[String, Int]()
    with open("realinput", "r") as f:
        var contents = f.read().split("\n")
        for line in contents:
            var occurrence = occurrences.get(String(line))
            if occurrence:
                occurrences[String(line)] = occurrence.value() + 1
            else:
                occurrences[String(line)] = 1

    var items = List[Tuple[String, Int]]()
    for entry in occurrences.items():
        items.append(Tuple(entry.key, entry.value))

    def cmp_by_value_descending(a: Tuple[String, Int], b: Tuple[String, Int]) -> Bool:
        return a[1] > b[1]
    
    sort(items, cmp_by_value_descending)
    
    print("part 1: ")
    print(atol(items[0][0])*atol(items[1][0])*atol(items[2][0]))

    def cmp_by_value_ascending(a: Tuple[String, Int], b: Tuple[String, Int]) -> Bool:
        return a[1] < b[1]
    
    sort(items, cmp_by_value_ascending)
    
    print("part 2: ")
    print(atol(items[0][0])*atol(items[1][0])*atol(items[2][0]))
