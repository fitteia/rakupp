unit module Checker;

sub check(&handler) is export {
    (&handler ~~ Block, &handler ~~ Code)
}
