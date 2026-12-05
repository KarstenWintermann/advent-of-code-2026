from std.collections import Set, Deque

def applyInstruction(current: Int, instruction: String) raises -> Int:
    var res = 0
    if instruction == "bksp":
        var current_str = String(current)
        if current_str.byte_length() == 1:
            res = 0
        else:
            res = atol(current_str[byte=0:current_str.byte_length()-1])
    elif instruction == "oct":
        res = atol(oct(current, prefix = ""))
    elif instruction[byte=0] == "*":
        res = current * (ord(String(instruction)[byte=1]) - ord("0"))
    elif instruction[byte=0] == "/":
        res = current / (ord(String(instruction)[byte=1]) - ord("0"))
    elif instruction.byte_length() >= 3 and instruction[byte=1:3] == "->":
        var current_str = String(current)
        res = atol(current_str.replace(String(instruction)[byte=0:1], String(instruction)[byte=3:4]))
    else:
        res = current * 10 + (ord(String(instruction)[byte=0]) - ord("0"))
    return res

def applyInstructions(current: Int, depth: Int, ref instructionset: List[String], mut resultset: Set[Int]) raises:
    resultset.add(current)
    if depth >= 3:
        return
    for instruction in instructionset:
        var res = applyInstruction(current, instruction)
        applyInstructions(res, depth+1, instructionset, resultset)

def main() raises:
    var instructionset = open("realinput", "r").read().split(" ")
    var instructionset_list: List[String] = []
    for instruction in instructionset:
        instructionset_list.append(String(instruction).replace("[", "").replace("]", ""))

    var resultset = Set[Int]()
    var sum = 0
    applyInstructions(0, 0, instructionset_list, resultset)
    for res in resultset:
        sum += res

    print("Sum Part 1:", sum)  

    var reached = Array[Bool, 10000]()
    var queue = Deque[Int]()
    queue.append(0)
    while len(queue) > 0:
        var current = queue.popleft()
        for instruction in instructionset_list:
            var res = applyInstruction(current, instruction)
            if res <= 9999 and not reached[res]:
                reached[res] = True
                queue.append(res)
    sum = 0
    for i in range(10000):
        if reached [i]:
            sum += i

    print("Sum Part 2:", sum)