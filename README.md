# tqdm Fortran Library

A Fortran library that provides a progress bar similar to Python's tqdm.

## Features
- Initialize progress bar with total steps
- Update progress dynamically
- Finish progress and move to the next line

## Usage
1. Include the `tqdm` module in your Fortran program.
2. Call `init_progress` to initialize the progress bar.
   - `n_steps`: Total number of steps for the progress bar.
   - `symbol` (optional): Character used to fill the progress bar.
   - `width` (optional): Width of the progress bar in characters.
3. Call `update_progress` in your loop to update the bar.
4. Call `finish_progress` when done.

## Explanation of `init_progress`
- `n_steps`: Sets the total number of steps for the progress bar, defining its maximum progress.
- `symbol` (optional): Custom character to display in the progress bar instead of the default `#`.
- `width` (optional): Specifies the width of the progress bar in characters. If not provided, it dynamically adjusts based on terminal size.

This setup allows flexible and dynamic progress bar visualization during long-running processes.

## Example
```fortran
program test_progress
    use tqdm
    implicit none
    integer :: i, n
    n = 30
    call init_progress(n)
    do i = 1, n
        call update_progress(i)
        call sleep(0.01) ! Simulate work
    end do
    call finish_progress()
    print *, 'Progress complete.'
end program test_progress
```

## License
MIT License