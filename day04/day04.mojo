def repeat(char: String, times: Int) -> String:
    var result = ""
    for _ in range(times):
        result += char
    return result

def matches(code: String, length: Int) -> Bool:
    for t in range(length, code.byte_length(), length):
        var testcode = repeat("?", t) + code
        for m in range(code.byte_length()):
            if code[byte=m] != testcode[byte=m] and String(testcode[byte=m]) != "?" and String(code[byte=m]) != "?":
                return False
    return True

def find_length(code: String) -> Int:
    for l in range(1, code.byte_length()):
        if matches(code, l):
            return l
    return code.byte_length()

def main() raises:
    var codes = open("realinput", "r").read()
    var individual_codes = codes.split("\n")
    var sum = 0
    for code in individual_codes:
        sum += find_length(String(code))
    print("part 1", sum)

    var all_codes = codes.replace("\n", "")
    print("part 2", find_length(all_codes))
