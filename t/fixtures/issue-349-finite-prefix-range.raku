# https://github.com/ash/rakupp/issues/349
# Run directly with rakupp or raku.
my $small = ^(2**62);
my $large = ^(2**63);
my $range = ^(2**64);
my @errors;

@errors.push("unexpected small range: {$small.raku}") unless $small.raku eq '^4611686018427387904';
@errors.push("unexpected large range: {$large.raku}") unless $large.raku eq '^9223372036854775808';
my $sample = try $range.rand;
@errors.push("rand failed for {$range.raku}: $!") unless $sample.defined;

die @errors.join("\n") if @errors;
say 'PASS';
