# FPM project with mixed source files

Run `fpm build` or `fpm run` from this directory. The program prints
`Result: 30`. No package dependencies or legacy compiler flags are needed.

- `app/main.f90` is the main program.
- `src/array_math.f90` defines a module procedure. Its assumed-shape array
  argument needs an explicit interface, which the caller gets via `use`.
- `src/standalone.f90` defines a subroutine and a function outside any
  module. The main program declares their explicit interfaces in an
  `interface` block. This keeps the implementations standalone and works
  with FPM's default compiler settings. In particular, a bare `external`
  declaration names a procedure but does not provide an explicit
  interface; FPM's default GNU debug build rejects those implicit calls.

The program computes the sum of squares of 1, 2 and 3, increments it,
then doubles it: 14 -> 15 -> 30.
