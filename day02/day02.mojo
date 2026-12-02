def index(s: String) -> Int:
    if s == "r": return 0
    if s == "o": return 1
    if s == "y": return 2
    if s == "g": return 3
    if s == "b": return 4
    if s == "v": return 5
    return 0

def distance(`from`: String, to: String) -> Int:
    var ret = index(to) - index(`from`)
    if ret <= 0:
        ret += 6
    return ret

def main() raises:
    with open("realinput", "r") as f:
        var contents = f.read()
        var result = distance("r", String(contents[byte=0]))
        for i in range(contents.byte_length()-1):
            result += distance(String(contents[byte=i]), String(contents[byte=(i + 1)]))
        print("Part 1 result:", result)

        var n_waypoints = [ 0, 0, 0, 0, 0, 0 ]
        for i in range(contents.byte_length()):
            n_waypoints[index(String(contents[byte=i]))] += 1
        var pos = "r"
        result = 0
        for i in range(contents.byte_length()):
            var longest = 0
            var nextpos = ""
            for dest in ["r", "o", "y", "g", "b", "v"]:
                if n_waypoints[index(dest)] > 0 and longest < distance(pos, dest):
                    longest = distance(pos, dest)
                    nextpos = dest
            result += distance(pos, nextpos)
            pos = nextpos
            n_waypoints[index(pos)] -= 1
        
        print("Part 2 result:", result)