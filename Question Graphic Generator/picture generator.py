import os
SCRIPT_DIR = os.path.dirname(os.path.abspath(__file__))
SIGN_PATH = os.path.join(SCRIPT_DIR, "pale_oak.png")
FONT_PATH = os.path.join(SCRIPT_DIR, "seven.ttf")

from PIL import Image, ImageDraw, ImageFont

letter_widths = [
    [" ",3],
    ["A",6],
    ["B",6],
    ["C",6],
    ["D",6],
    ["E",6],
    ["F",6],
    ["G",6],
    ["H",6],
    ["I",4],
    ["J",6],
    ["K",6],
    ["L",6],
    ["M",6],
    ["N",6],
    ["O",6],
    ["P",6],
    ["Q",6],
    ["R",6],
    ["S",6],
    ["T",6],
    ["U",6],
    ["V",6],
    ["W",6],
    ["X",6],
    ["Y",6],
    ["Z",6],
    ["a",6],
    ["b",6],
    ["c",6],
    ["d",6],
    ["e",6],
    ["f",5],
    ["g",6],
    ["h",6],
    ["i",2],
    ["j",6],
    ["k",5],
    ["l",3],
    ["m",6],
    ["n",6],
    ["o",6],
    ["p",6],
    ["q",6],
    ["r",6],
    ["s",6],
    ["t",4],
    ["u",6],
    ["v",6],
    ["w",6],
    ["x",6],
    ["y",6],
    ["z",6],
    ["1",6],
    ["2",6],
    ["3",6],
    ["4",6],
    ["5",6],
    ["6",5],
    ["7",6],
    ["8",6],
    ["9",2],
    ["0",6],
    [",",2],
    [".",2],
    [":",2],
    ["%",6],
    [r"'",2],
    [r'"',4],
    ["?",6],
    ["!",2],
]

question_number = str(input("Question Number: "))
image_number = str(input("Image Number: "))

# Get Pale Oak Sign
im = Image.open(SIGN_PATH)
width, height = im.size

# Prepare Canvas
canvas = im.copy()
draw = ImageDraw.Draw(canvas)
font = ImageFont.truetype(FONT_PATH,135)
canvas.paste(im)

# Create line
line = 1
line_start = 0
current_letter = 0
most_recent_space = 0
total_width = 0

# List of Lines
text_to_write_list = []

# Keep generating lines until text is finished

TEXT_PATH = os.path.join(SCRIPT_DIR, "question.txt")
with open(TEXT_PATH, "r") as f:
    text = f.readline()
    text.strip("\n")

while current_letter < len(text):
    # Set where the line starts
    # Calculate width of line
    line_start = most_recent_space
    current_letter = most_recent_space
    total_width = 0
    text_to_write = ""
    while total_width <= 146 and current_letter < len(text):
        # Check every letter
        for i in range(0,len(letter_widths)):
            # Increase the length
            if text[current_letter] == letter_widths[i][0]:
                total_width = total_width + letter_widths[i][1]
                # Track where most recent space is
                if text[current_letter] == " ":
                    most_recent_space = current_letter + 1
            else:
                total_width = total_width + 5
        current_letter = current_letter + 1
    if current_letter == len(text):
        most_recent_space = len(text)
    for i in range(line_start,most_recent_space):
        text_to_write = text_to_write + text[i]
    text_to_write_list.append(text_to_write)
    
    line = line + 1

# Write lines
# offset = 1 / (0.001 * len(text_to_write_list))
if len(text_to_write_list) > 6:
    print("Line count is over 6, please remove the text:")
    print(f"\n{text_to_write_list[5]}\n{text_to_write_list[6]}")

offset = (-100 * len(text_to_write_list)) + 650 

for i in range(0, len(text_to_write_list)):
    textpos = (width/24, height/7*i + offset)
    draw.text(textpos, text_to_write_list[i], font=font, fill=(0, 0, 0))
canvas.save(os.path.join(SCRIPT_DIR, f"Question_{question_number}_{image_number}.png"))