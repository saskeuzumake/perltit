#!/usr/bin/env perl
# Глава 15. Решение задачи 15.3
use strict;
use warnings;
use utf8;
use File::Temp qw(tempfile);
binmode STDOUT, ':encoding(UTF-8)';

my ($out, $path) = tempfile(UNLINK => 1);
binmode $out, ':encoding(UTF-8)' or die $!;
print {$out} "ёж\nПривет\n" or die $!;
close($out) or die $!;

open(my $in, '<:encoding(UTF-8)', $path) or die $!;
my ($lines, $chars) = (0, 0);
while (defined(my $line = <$in>)) {
    $lines++;
    $chars += length $line;
}
close($in) or die $!;
print "Строк: $lines; кодовых точек: $chars\n";
