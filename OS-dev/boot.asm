;**************************
;Bootloader - Does nothing
;**************************

org     0x7c00               ;Assembler directive org loaded by bios at 0x7c00

bits    16	                 ;Assembler directive bits specifing that we are running in 16 bit real mode      

start:                       ;Defines program entry point

     cli                     ;Clears the interrupt flag this causes maskable interrupts to be ignored by the processor until we reenable it
                             ;I assume we need to do this so that the bootloader doesn't get interrupted

     hlt                     ;halts the logical processor that executes this instruction
                             ;this is a privilaged instruction so we may have to put the bootloader in a different mode (haven't looked into it)
                             ;An enabled interrupt (including NMI and SMI), a debug exception, the BINIT# signal, the INIT# signal, 
                             ;or the RESET# signal will resume execution. If an interrupt (including NMI) is used to resume execution 
                             ;after a HLT instruction, the saved instruction pointer (CS:EIP) points to the instruction following the 
                             ;HLT instruction.

     ;Since we are in 16 bit mode these two instructions take a total of 1 bytes each (2 bytes total)

times 510 - ($-$$) db 0     ;$ is a special token that evaluates to the start of the current line holding the expression
                            ;$$ evaluates to the start of the current section in this case 0x7c00
                            ;($-$$) is the current position - the start of the current section telling us how far we are 
                            ;into the current section
                            ;db is a pseudo instruction to declare initialized data in the output file
                            ;This entire thing basically fill 510 bytes because the file must be EXACTLY 512 bytes
                            ;Because its exactly 1 sector of a disk
dw 0xAA55