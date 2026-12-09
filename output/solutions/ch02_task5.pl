#!/usr/bin/env perl
# Решение задачи 2.5
use strict;
use warnings;

my $text = "Perl perl PERL";
$text =~ s/perl/language/ig;
print "$text\n";
