! Driver test for tqdm library
program test_progress
    use tqdm
    implicit none
    integer :: i, n
    
    n = 30
    call init_progress(n) ! Initialize with 100 steps, width 40, symbol '*'

    do i = 1, n
        call update_progress(i)
        call sleep(0.01) ! Simulate work (sleep for 10 ms)
    end do

    call finish_progress()
    print *, 'Progress complete.'

contains
    ! Sleep for seconds (fractional allowed)
    subroutine sleep(seconds)
        real, intent(in) :: seconds
        call system('sleep ' // trim(adjustl(to_string(seconds))))
    end subroutine sleep

    ! Convert real to string
    function to_string(x) result(str)
        real, intent(in) :: x
        character(len=20) :: str
        write(str, '(F6.2)') x
    end function to_string

end program test_progress
