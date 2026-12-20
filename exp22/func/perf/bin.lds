OUTPUT_ARCH(loongarch)
ENTRY(_start)

MEMORY
{
    rom (rx)  : ORIGIN = 0x1c000000, LENGTH = 256K
    ram (rwx) : ORIGIN = 0x1c040000, LENGTH = 768K
}

SECTIONS
{
    .text.start : { KEEP(*(.text.start)) } > rom
    .text.finish ORIGIN(rom) + 0x100 : { KEEP(*(.text.finish)) } > rom
    .text : { *(.text .text.*) } > rom
    .rodata : {
        *(.rodata .rodata.* .srodata .srodata.*)
        . = ALIGN(16);
        __data_load = .;
    } > rom

    .data : AT(__data_load) ALIGN(16)
    {
        __data_start = .;
        *(.data .data.* .sdata .sdata.*) *(.got .got.*)
        . = ALIGN(4);
        __data_end = .;
    } > ram
    ASSERT(__data_load == LOADADDR(.data), "__data_load mismatch with LOADADDR(.data)")

    /DISCARD/ : { *(.eh_frame*) }

    .bss (NOLOAD) : ALIGN(4)
    {
        __bss_start = .;
        *(.bss .bss.* .sbss .sbss.* COMMON)
        . = ALIGN(4);
        __bss_end = .;
    } > ram

    __stack_top = ORIGIN(ram) + LENGTH(ram);
    ASSERT(LOADADDR(.data) + SIZEOF(.data) <= ORIGIN(rom) + LENGTH(rom),
           "Perf ROM image exceeds 256 KiB")
    ASSERT(__bss_end <= __stack_top - 32K,
           "Perf image leaves less than 32 KiB for the stack")
}
