import sys
import re

# Declare instruction set
instruction_set = { 
                    'ld_const':  0x00, 'ldnf_const': 0x01,
                    'alloc_local': 0x10, 'ld_local': 0x11, 'st_local': 0x12, 'ld_global': 0x13, 'st_global': 0x14, 
                   'add_b': 0x20, 'sub_b': 0x21, 'inc': 0x22, 'inc_local': 0x23,
                    'and_b': 0x30, 'or_b': 0x31,
                    'cmp_eq': 0x40,'cmp_neq': 0x41,'cmp_l': 0x42,'cmp_le': 0x43,'cmp_g': 0x44,'cmp_ge': 0x45,
                    'jmp': 0x50, 'br': 0x51, 'br_true': 0x52, 'br_false': 0x53,
                   'rcall': 0xFB, 'call': 0xFC, 'return': 0xFD, 'exit1': 0xFE, 'exit': 0xFF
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
    line_stripped = re.sub(r"[\n\t\s]*", "", line)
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
    
    buffer.append(opcode.to_bytes(1, 'big'))
    return (byte_counter + 1, opcode)

# Registers the label with the corresponding byte number
# throws an error if the label already exists
def register_label(byte_counter, label):
    if label in label_to_nbyte.keys():
        raise Exception("{} is already in use".format(label))
    label_to_nbyte[label] = byte_counter

# Converts and integer representation into a byte representation in a big endian form
def convert_int_to_bytes(nbytes, arg):
    bytes_str = arg.to_bytes(nbytes, 'big').hex(',', 1)
    arg_bytes = [bytes.fromhex(byte) for byte in bytes_str.split(',')]

    return arg_bytes
    
# Main script starts here
if __name__ == '__main__':
    current_instruction = 0
    # This is a buffer used to store everything that is going to be written to the file
    buffer = []
    # Usefull for replacements of line numbers
    byte_counter = 0
    # Dictionary used to map each label to the corresponding byte
    label_to_nbyte = {}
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
                    if current_instruction == 0x50 or current_instruction == 0xFC:
                        subs_byte_for_label[byte_counter] = content
                        # Case where it's a absolute reference
                        buffer.append(b'\x01')
                        buffer.append(b'\x01')
                        byte_counter += 2
                    else:
                        # Register byte index to later substitution
                        subs_byte_for_label[byte_counter] = content
                        # Append a null byte in the index to be used after
                        buffer.append(b'\x00')
                        byte_counter += 1
                        # For now append a zero after for call instructions
                # Treat as a numerical argument
                else:
                    arg = int(content, 16) if content.startswith('0x') else int(content)
                    if current_instruction == 0x00 or current_instruction == 0x01:
                        arg_bytes = convert_int_to_bytes(2, arg)
                    else:
                        arg_bytes = convert_int_to_bytes(1, arg)
                        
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
        if buffer[idx_byte] == b'\x01':
            arg_bytes = label_to_nbyte[subs_byte_for_label[idx_byte]].to_bytes(2, 'big')
            buffer[idx_byte] = arg_bytes[0] 
            buffer[idx_byte+1] = arg_bytes[1]
            skip_iter = True
        else:
            # Since PC always points to the next bytecode to execute one needs to add 1
            # to idx_byte value
            offset = 1
            if buffer[idx_byte-1] == b'\xfb':
                offset = 2
            difference_bytes = label_to_nbyte[subs_byte_for_label[idx_byte]] - (idx_byte +offset)
            if difference_bytes > 0xFF: raise "The relative jump can't be performed (difference exceeds 0xFF)"
            buffer[idx_byte] = difference_bytes.to_bytes(1, 'big', signed=True)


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
