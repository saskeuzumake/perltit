#!/usr/bin/env perl
# Глава 2. defined и значения по умолчанию
use strict;
use warnings;

my $name = shift @ARGV;
$name = "гость" unless defined $name;
print "Здравствуйте, $name!\n";
