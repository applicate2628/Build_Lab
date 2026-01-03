module hello_mod
    use iso_c_binding
contains
    subroutine hello_c() bind(C, name="hello_c")
        print *, "Hello from Fortran!"
    end subroutine hello_c
end module hello_mod
