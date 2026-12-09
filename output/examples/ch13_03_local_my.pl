#!/usr/bin/env perl
use strict;
use warnings;
our $value = 'global';
sub lexical { my $value = 'my'; print "$value\n" }
sub dynamic { local $value = 'local'; print "$value\n" }
lexical();
print "$value\n";
dynamic();
print "$value\n";
