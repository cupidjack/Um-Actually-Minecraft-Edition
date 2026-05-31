import os
SCRIPT_DIR = os.path.dirname(os.path.abspath(__file__))
FILE_PATH = os.path.join(SCRIPT_DIR, "ep3.mcfunction")

question = str("")
BURIED_TREASURE = [5, 9, 12]

with open(FILE_PATH, "w") as f:
    f.write("")

with open(FILE_PATH, "a") as f:
    f.write(f'execute if score question question_number matches 0 run return run tellraw @a "Game has not started yet."\n')
    f.write(r'tellraw @a [{"bold":true,"text":"\nQuestion "},{"bold":true,"score":{"name":"question","objective":"question_number"}},{"bold":true,"text":":"}]')
    f.write("\n")
    for i in range(0,13):
        question_number = i + 1
        if question_number in BURIED_TREASURE:
            f.write(f'execute if score question question_number matches {question_number} run tellraw @a "Buried Treasure Question"\n')
        else:
            question = str(input(f"Please input Question {question_number}: "))
            question = question.replace("(newline)", r'\n\n')
            f.write(f'execute if score question question_number matches {question_number} run tellraw @a "{question}"\n')
    f.write(f'tellraw @a ""')