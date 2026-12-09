#!/usr/bin/env perl
# Глава 10. Решение задачи 10.1: параметры командной строки
use strict;
use warnings;

@ARGV = ("-n", 2, "alpha", "beta", "gamma") unless @ARGV;

my $n;
if (@ARGV >= 2 && $ARGV[0] eq "-n") {
    shift @ARGV;
    $n = shift @ARGV;
}
$n //= scalar @ARGV;
my $last = $n - 1 < $#ARGV ? $n - 1 : $#ARGV;
my @words = @ARGV[0 .. $last];
print "$_\n" for @words;
