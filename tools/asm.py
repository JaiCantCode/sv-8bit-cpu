import sys

REGISTERS = {'R0': 0, 'R1': 1, 'R2': 2, 'R3': 3}

OPCODES = {
    # instruction: (shape, opcode)
    'NOP':   ('none',    0b0000),
    'HALT':  ('none',    0b1111),
    'LI':    ('rd_imm8', 0b0010),
    'JAL':   ('rd_imm8', 0b0011),
    'JR':    ('rs',      0b0100),
    'OUT':   ('rs',      0b1110),
    'BEQ':   ('branch',  0b1001),
    'BNE':   ('branch',  0b0101),
    'BLT':   ('branch',  0b1010),
    'JMP':   ('jump',    0b1000),

    # ALU group: the second value is the FUNCT, the opcode is always 0001
    'ADD':   ('alu',     0b000),
    'SUB':   ('alu',     0b001),
    'AND':   ('alu',     0b010),
    'OR':    ('alu',     0b011),
    'XOR':   ('alu',     0b100),
    'NOT':   ('not',     0b101),

    # memory
    'LOAD':  ('mem',     0b0110),
    'STORE': ('mem',     0b0111),

    # register + 6-bit immediate
    'SHL':   ('shift',   0b1011),
    'SHR':   ('shift',   0b1100),
    'ADDI':  ('addi',    0b1101),
}

# How many operands each shape expects (not counting the mnemonic itself)
OPERAND_COUNT = {
    'none': 0, 'rd_imm8': 2, 'rs': 1, 'branch': 3, 'jump': 1,
    'alu': 3, 'not': 2, 'mem': 3, 'shift': 3, 'addi': 3,
}


def parse_reg(token, line_num):
    if token not in REGISTERS:
        print(f"Line {line_num}: Bad Register '{token}'")
        sys.exit(1)
    return REGISTERS[token]


def parse_num(token, lo, hi, line_num):
    try:
        value = int(token, 0)          # handles 42, -1, 0x2A
    except ValueError:
        try:
            value = int(token, 10)     # fallback: accepts leading zeros like 04
        except ValueError:
            print(f"Line {line_num}: Bad Number '{token}'")
            sys.exit(1)
    if value < lo or value > hi:
        print(f"Line {line_num}: value {value} out of range ({lo}..{hi})")
        sys.exit(1)
    return value


def parse_target(token, labels, line_num):
    if token in labels:
        return labels[token]
    # Not a known label. If it doesn't look like a number, it's a missing/misspelled label.
    if not (token[0].isdigit() or token[0] == '-'):
        print(f"Line {line_num}: undefined label '{token}'")
        sys.exit(1)
    return parse_num(token, 0, 255, line_num)


def encode(line_num, tokens, labels):
    instruction = tokens[0]
    if instruction not in OPCODES:
        print(f"Line {line_num}: Bad Instruction '{instruction}'")
        sys.exit(1)

    shape, op = OPCODES[instruction]

    expected = OPERAND_COUNT[shape]
    got = len(tokens) - 1
    if got != expected:
        print(f"Line {line_num}: {instruction} expects {expected} operands, got {got}")
        sys.exit(1)

    match shape:
        case 'none':
            # HALT, NOP
            return op << 12
        case 'rd_imm8':
            # LI rd, imm8   /   JAL rd, target
            rd  = parse_reg(tokens[1], line_num)
            imm = parse_target(tokens[2], labels, line_num)
            return (op << 12) | (rd << 10) | imm
        case 'rs':
            # OUT rs   /   JR rs   (register goes in [9:8])
            rs = parse_reg(tokens[1], line_num)
            return (op << 12) | (rs << 8)
        case 'branch':
            # BEQ/BNE/BLT rs1, rs2, target   (rs2 goes in [11:10], rs1 in [9:8])
            rs1    = parse_reg(tokens[1], line_num)
            rs2    = parse_reg(tokens[2], line_num)
            target = parse_target(tokens[3], labels, line_num)
            return (op << 12) | (rs2 << 10) | (rs1 << 8) | target
        case 'addi':
            # ADDI rd, rs1, imm   (signed, so mask to 6 bits)
            rd  = parse_reg(tokens[1], line_num)
            rs1 = parse_reg(tokens[2], line_num)
            imm = parse_num(tokens[3], -32, 31, line_num)
            return (op << 12) | (rd << 10) | (rs1 << 8) | (imm & 0x3F)
        case 'jump':
            # JMP target
            target = parse_target(tokens[1], labels, line_num)
            return (op << 12) | target
        case 'alu':
            # ADD/SUB/AND/OR/XOR rd, rs1, rs2   (op holds the FUNCT; opcode is always 0001)
            rd  = parse_reg(tokens[1], line_num)
            rs1 = parse_reg(tokens[2], line_num)
            rs2 = parse_reg(tokens[3], line_num)
            return (0b0001 << 12) | (rd << 10) | (rs1 << 8) | (rs2 << 6) | op
        case 'not':
            # NOT rd, rs1   (same as ALU with rs2 = R0)
            rd  = parse_reg(tokens[1], line_num)
            rs1 = parse_reg(tokens[2], line_num)
            return (0b0001 << 12) | (rd << 10) | (rs1 << 8) | op
        case 'mem':
            # LOAD rd, [base+off]  /  STORE src, [base+off]
            # tokens after cleanup: ['LOAD', 'R1', 'R0', '10']
            reg  = parse_reg(tokens[1], line_num)
            base = parse_reg(tokens[2], line_num)
            off  = parse_num(tokens[3], 0, 63, line_num)
            return (op << 12) | (reg << 10) | (base << 8) | off
        case 'shift':
            # SHL/SHR rd, rs1, amount
            rd     = parse_reg(tokens[1], line_num)
            rs1    = parse_reg(tokens[2], line_num)
            amount = parse_num(tokens[3], 0, 7, line_num)
            return (op << 12) | (rd << 10) | (rs1 << 8) | amount
        case _:
            print(f"Line {line_num}: no encoder for shape '{shape}'")
            sys.exit(1)


# ---------------- Read and clean the source ----------------
if len(sys.argv) < 2:
    print("usage: python3 tools/asm.py <program.asm> [output.hex]")
    sys.exit(1)

script = sys.argv[1]
program = []

with open(script, 'r', encoding='utf-8') as file:
    for line_num, line in enumerate(file, start=1):
        line = line.split('#')[0]
        line = line.strip().upper()
        if len(line) == 0:
            continue
        line = line.replace(',', ' ')
        line = line.replace('[', ' ')
        line = line.replace(']', ' ')
        line = line.replace('+', ' ')
        tokens = line.split()
        program.append((line_num, tokens))

# ---------------- Pass 1: find labels ----------------
labels = {}
instructions = []
address = 0

for line_num, tokens in program:
    if tokens[0].endswith(':'):
        name = tokens[0][:-1]
        if name in labels:
            print(f"Line {line_num}: duplicate label '{name}'")
            sys.exit(1)
        labels[name] = address
        tokens = tokens[1:]
    if tokens:
        instructions.append((line_num, address, tokens))
        address += 1

if len(instructions) > 256:
    print(f"Program too long: {len(instructions)} instructions (max 256)")
    sys.exit(1)

# ---------------- Pass 2: encode everything first ----------------
# Encoding before opening the output means an error never leaves a half-written .hex file.
hex_lines = []
for line_num, address, tokens in instructions:
    word = encode(line_num, tokens, labels)
    hex_lines.append(f"{word:04X}   // {address}: {' '.join(tokens)}\n")

# ---------------- Write the .hex file, padded to 256 words ----------------
out_path = sys.argv[2] if len(sys.argv) > 2 else script.rsplit('.', 1)[0] + '.hex'
with open(out_path, 'w') as out:
    for i in range(256):
        hex_line = "0000\n"
        if len(hex_lines) > i:
            hex_line = hex_lines[i]
        out.write(hex_line)

print(f"Assembled {len(instructions)} instructions -> {out_path}")
