! progress.f90
! Fortran library for progress bar similar to Python's tqdm

module tqdm
    implicit none
    private
    public :: init_progress, update_progress, finish_progress

    integer :: total_steps = 0
    integer :: current_step = 0
    integer, parameter :: offset_length = 8 ! Length for percentage and brackets `[DDD%] ` + 1 for carriage return
    character(len=1) :: bar_char = '#'
    integer :: bar_width = 0

contains

    ! Initialize the progress bar
    subroutine init_progress(n_steps, symbol, width)
        integer, intent(in) :: n_steps
        integer, intent(in), optional :: width
        character(len=1), intent(in), optional :: symbol
        integer :: cols
        total_steps = n_steps
        current_step = 0
        if (present(symbol)) bar_char = symbol
        if (.not. present(width)) then
            cols = get_terminal_size()
            bar_width = cols - offset_length ! Leave space for percentage and brackets
        end if
        if (present(width)) bar_width = width - offset_length
        call update_progress(0)
    end subroutine init_progress

    function get_terminal_size() result(cols)
        integer :: cols
        integer :: rows, un

        call execute_command_line('stty size > fort.1', wait=.true.)
        open(newunit= un, file='fort.1', status='old', action='read')
        read(un, *) rows, cols
        close(un)
    end function get_terminal_size

    ! Update the progress bar with the current step
    subroutine update_progress(step)
        integer, intent(in) :: step
        integer :: filled, percent
        character(len=bar_width) :: bar
        character(len=bar_width+offset_length) :: out_str

        current_step = step
        if (total_steps <= 0) return

        percent = int(100.0 * current_step / total_steps)
        filled = int(bar_width * current_step / total_steps)
        bar = repeat(bar_char, filled) // repeat(' ', bar_width - filled)
        !print *, 'percent', percent, 'filled', filled, 'bar', bar, 'bar_char', bar_char, 'bar_width', bar_width
        write(out_str, '(A,A,I3,A,A)') &
            achar(13), '[', percent, '%] ', bar
        write(*,'(A)', advance='no') trim(out_str)
        if (current_step == total_steps) then
            write(*,*) ''
        end if
    end subroutine update_progress

    ! Finish the progress bar (move to next line)
    subroutine finish_progress()
        write(*,*) ''
    end subroutine finish_progress

end module tqdm
