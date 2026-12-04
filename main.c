__attribute__((naked, noreturn)) void _reset(void){
    for(;;)(void) 0;
}

extern void _estack(void);

__attribute__((section(".vectors"))) void  (*const tab[16 + 43])(void) = {

    _estack, _reset
};
