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

## Alternative: omit the standalone procedure interfaces

To call `increment` and `twice` without the `interface` block, add this to
`fpm.toml`:

```toml
[fortran]
implicit-external = true
```

This option permits implicit external interfaces (see the
[FPM manifest reference](https://fpm.fortran-lang.org/spec/manifest.html#implicit-external)).
In `app/main.f90`, replace `implicit none(type, external)` and the entire
`interface ... end interface` block with:

```fortran
implicit none
integer :: twice
```

The main program contains this alternative as commented-out code. Use plain
`implicit none` here because `implicit none(type, external)` still requires
external procedures to have an explicit interface or an `external` declaration,
regardless of the manifest setting. `twice` needs an integer return-type
declaration because implicit typing remains disabled. `increment` needs no
declaration in this version. The calls and the rest of the program stay the same.

These standalone procedures accept scalar integer arguments, so implicit
interfaces work for them. Keep `use array_math, only: sum_squares`: the
assumed-shape array argument of `sum_squares` requires an explicit interface,
which the module supplies. The manifest option does not remove that language
requirement. Explicit interfaces also let the compiler check argument types and
ranks at the call sites; implicit interfaces lose that checking.

Run `fpm run` after making the changes; the result is still `Result: 30`.
