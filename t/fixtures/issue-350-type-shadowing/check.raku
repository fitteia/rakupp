# https://github.com/ash/rakupp/issues/350
# Run with the fixture directory on the module search path (-I).
use Checker;
use Mine;

my ($block, $code) = check(-> $value { $value });
die "core type checks: Block=$block, Code=$code" unless $block && $code;
say 'PASS';
