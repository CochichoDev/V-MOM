import sys

# Declare instruction set
instruction_set = { 
                    'ldi_local':  0x00, 'ldi_global': 0x01, 'mov': 0x02, 
                   'addi': 0x10, 'andi': 0x14, 'inc': 0x16, 'dec': 0x17, 
                    'br_eq': 0x40,'br_neq': 0x41,'br_l': 0x42,'br_le': 0x43,'br_g': 0x44,'br_ge': 0x45,'br': 0x46,
                    'call': 0xFD, 'return': 0xFE, 'exit': 0xFF
                  }

# Returns the file object to write or throws an exception if the format is not valid
# The available formats are: bin, array
def open_file_write_format(format, file_name): 
    if format == "bin":
        open_format = 'wb'
    elif format == "array":
        open_format = 'w'
    else:
        raise Exception("The specified output format is not valid")

    try:
        return open(sys.argv[3], open_format)
    except:
        raise Exception("{} was not able to be open to write".format(file_name))

# Returns the file object or throws an exception
def open_file_read(file_name):
    try:
        return open(sys.argv[2], 'r')
    except:
        raise Exception("{} was not able to be open for read".format(file_name))

# Returns true if the line doesn't need any handling
def line_is_trash(line):
    line_stripped = line.rstrip()
    if len(line_stripped) == 0 or line_stripped[0] == ';':
        return True
    return False

# Returns the line contents in an array format
def get_line_contents(line):
    line = line.replace(' ',',').rstrip()
    items = line.split(',')
    contents = []
    for item in items:
        if len(item) > 0: contents.append(item)
    return contents

# Store the opcode and returns a new byte_count
def handle_opcode(byte_counter, content, buffer):
    try:
        opcode = instruction_set[content]
    except KeyError:
        raise KeyError("{} is not a valid opcode".format(content))
    
    buffer.append(opcode.to_bytes(1, 'little'))
    return (byte_counter + 1, opcode)

# Registers the label with the corresponding byte number
# throws an error if the label already exists
def register_label(byte_counter, label):
    if label in label_to_byte.keys():
        raise Exception("{} is already in use".format(label))
    if byte_counter > 0xFF:
        raise Exception("{} refers to a not reachable byte (higher than 0xFF)".format(label))
    label_to_byte[label] = byte_counter

# Converts and integer representation into a byte representation in a big endian form
def convert_int_to_bytes(arg):
    if arg > 0xFF:
        # Create one separate list item for each byte (idk if it is needed to call first the to_bytes method)
        bytes_str = arg.to_bytes(2, 'little').hex(',', 1)
    else:
        bytes_str = arg.to_bytes(2, 'little').hex(',', 1)
    arg_bytes = [bytes.fromhex(byte) for byte in bytes_str.split(',')]

    return arg_bytes

def convert_reg_to_byte(arg):
    return arg.to_bytes(1, 'little')
    
# Main script starts here
if __name__ == '__main__':
    current_instruction = 0
    # This is a buffer used to store everything that is going to be written to the file
    buffer = []
    # Usefull for replacements of line numbers
    byte_counter = 0
    # Dictionary used to map each label to the corresponding byte
    label_to_byte = {}
    # Dictionary to store the number of the byte to be replaced with the corresponding label (important cause it may not yet be defined)
    subs_byte_for_label = {}

    # The program source file
    program_file = open_file_read(sys.argv[2])
    # Open the output file having into consideration the format
    output_file = open_file_write_format(sys.argv[1], sys.argv[3])

    for idx_line, line in enumerate(program_file.readlines()):
        if line_is_trash(line): continue

        contents = get_line_contents(line)

        # Check if line is definition of new label
        # If it is a label take into account that the label is until the last-1 character cause of the :
        if contents[0].endswith(':'): register_label(byte_counter, contents[0][:-1])
        else:
            try:
                byte_counter, current_instruction = handle_opcode(byte_counter, contents[0], buffer)
            except KeyError as e:
                print("Error in line number {}".format(idx_line + 1))
                print(e)
                exit(1)
            contents.pop(0)

            # After the indentification of the opcode one proceeds to handle the arguments
            arg_bytes = None
            for content in contents:
                # Ignore any garbage argument (may not be a wise choise)
                if len(content) == 0:
                    continue

                # Identify if the argument is a label and store it in a dictionary for further substitution
                if not content.isdigit():
                    if content[0] == 'r':
                        content = content[1:]
                        arg = int(content, 16) if content.startswith('0x') else int(content)
                        buffer.append(convert_reg_to_byte(arg))
                        byte_counter += 1
                        continue 
                    # Register byte index to later substitution
                    subs_byte_for_label[byte_counter] = content
                    # Append a null byte in the index to be used after
                    if (current_instruction >= 0x40 and current_instruction <= 0x46):
                        buffer.append(b'\x00')
                        byte_counter += 1
                    elif current_instruction == 0xfd:
                        buffer.append(b'\x00')
                        buffer.append(b'\x00')
                        byte_counter += 2
                    # For now append a zero after for call instructions
                # Treat as a numerical argument
                else:
                    arg = int(content, 16) if content.startswith('0x') else int(content)
                    arg_bytes = convert_int_to_bytes(arg)
                        
                    for arg_byte in arg_bytes:
                        buffer.append(arg_byte)
                        byte_counter += 1

    skip_iter = False
    # Fix the line replacements for the correspoding byte
    for idx_byte in subs_byte_for_label.keys():
        if skip_iter:
            skip_iter = False
            continue
        # In here it's important to subtract one from the result of the byteidx_line_replace list since the line numbers start from 1
        # instead of 0
        if buffer[idx_byte] == b'\x00':
            difference_bytes = label_to_byte[subs_byte_for_label[idx_byte]] - (idx_byte + 3)
            buffer[idx_byte] = difference_bytes.to_bytes(1, 'little', signed=True)
        else:
            arg_bytes = label_to_nbyte[subs_byte_for_label[idx_byte]].to_bytes(2, 'little')
            buffer[idx_byte] = arg_bytes[0]
            buffer[idx_byte+1] = arg_bytes[1]
            skip_iter = True


    # Treat data and flush buffer contents into output_file
    for idx, item in enumerate(buffer):
        if sys.argv[1] == "array":
            item = '0x' + item.hex()
            # If it's not the last element then add a comma (usefull for array format)
            if idx != len(buffer)-1:
                item += ','
        output_file.write(item)


    program_file.close()
    output_file.close()
