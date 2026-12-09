#!/usr/bin/env perl
# Глава 2. Чтение через ARGV
use strict;
use warnings;

while (defined(my $line = <>)) {
    chomp $line;
    print "$. : $line\n";
}
