#!/usr/bin/env perl
use strict;
use warnings;
my ($a, $b) = ('10', '10.0');
print $a == $b ? "численно равны\n" : "численно различаются\n";
print $a eq $b ? "строки равны\n" : "строки различаются\n";
