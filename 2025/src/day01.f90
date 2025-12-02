module day01
    use aoc_lib, only: load_input
    use M_strings, only: split
    implicit none

    private
    public :: main

contains
    subroutine main
        character(len=:), allocatable :: input, rotations(:), direction
        integer :: dial, password, crosses, n, step, sign, r, d

        input = load_input("inputs/day01.txt")
        call split(input, rotations, delimiters=achar(10))

        dial = 50
        password = 0
        crosses = 0

        do n = 1, size(rotations)
            direction = rotations(n)(1:1)
            read(rotations(n)(2:len(rotations(n))),*) step
      
            if (direction == "L") then
                sign = -1
                r = 0
            else
                sign = 1
                r = 100
            end if

            
            if (dial == 0) then
                d = 100
            else
                d = r - (dial * sign)
            end if

            step = step * sign
            dial = modulo((dial + step), 100)

            if (dial == 0) then
                password = password + 1
            end if

            if (abs(step) >= d) then
                crosses = crosses + ((abs(step) - d) / 100) + 1
            end if
        end do

        write(*, '(a, i0)') "Part 1: ", password
        write(*, '(a, i0)') "Part 2: ", crosses

    end subroutine main
end module day01