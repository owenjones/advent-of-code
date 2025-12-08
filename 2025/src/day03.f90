module day03
    use aoc_lib, only: load_input
    use M_strings, only: split
    use stdlib_sorting, only: sort
    implicit none

    private
    public :: main

contains
    function get_largest_joltage(bank) result(joltage)
        character(len=*), intent(in) :: bank
        character :: A, B, C
        character(2) :: joined
        integer :: joltage, n, i
        integer, allocatable :: batteries(:), inner(:)

        ! find largest number (or first incidence of) - A - check index in string, if we
        ! have some more string to the right to consume, find largest number in that - B - and combine
        ! - AB; if we don't, use the second largest number in initial string - C - and combine - CA

        allocate(batteries(len(bank)))
        do n = 1, len(bank)
            read(bank(n:n), *) batteries(n)
        end do
        call sort(batteries, .true.)

        write(A, "(I1)") batteries(1)
        i = index(bank, A)

        if (i < len(bank)) then     
            allocate(inner(len(bank) - i))
            do n = (i + 1), len(bank)
                read(bank(n:n), *) inner(n - i)
            end do
            call sort(inner, .true.)

            write(B, "(I1)") inner(1)
            joined = A // B
        else
            write(C, "(I1)") batteries(2)
            joined = C // A
        end if

        read(joined, *) joltage
    end function get_largest_joltage

    subroutine main
        character(len=:), allocatable :: input, banks(:)
        integer :: joltage, n

        input = load_input("inputs/day03.txt")
        call split(input, banks, achar(10))

        joltage = 0
        do n = 1, size(banks)
            joltage = joltage + get_largest_joltage(banks(n))
        end do

        write(*, '(a, i0)') "Part 1: ", joltage

    end subroutine main
end module day03
