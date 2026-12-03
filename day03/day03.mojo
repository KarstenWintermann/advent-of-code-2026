def main() raises:
    var found_squares = 0
    with open("realinput", "r") as f: 
        var contents = f.read().split("\n")
        for row in range(len(contents)):
            for col in range(contents[row].byte_length()):
                for edge_length in range(contents[row].byte_length() - max(col, row)):
                    if edge_length > 0 and
                       contents[row][byte=col] == "#" and 
                       contents[row][byte=(col + edge_length)] == "#" and
                       contents[row + edge_length][byte=col] == "#" and
                       contents[row + edge_length][byte=(col + edge_length)] == "#":
                        found_squares += 1

        print("Part 1 result:", found_squares)

        found_squares = 0
        for row in range(len(contents)):
            for col in range(contents[row].byte_length()):
                for edge_length in range(contents[row].byte_length() - max(col, row)):
                    for rotation in range(min(col, len(contents)-1-row-edge_length)+1):
                        if edge_length > 0 and
                           contents[row][byte=col] == "#" and 
                           contents[row + rotation][byte=(col + edge_length)] == "#" and
                           contents[row + edge_length][byte=(col - rotation)] == "#" and
                           contents[row + edge_length + rotation][byte=(col + edge_length - rotation)] == "#":
                            found_squares += 1

        print("Part 2 result:", found_squares)