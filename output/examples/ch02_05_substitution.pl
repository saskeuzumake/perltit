#!/usr/bin/env perl
# Глава 2. Замена в строке
use strict;
use warnings;

my $text = "Perl is practical";
$text =~ s/practical/powerful/;
print "$text\n";
