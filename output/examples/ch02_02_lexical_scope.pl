#!/usr/bin/env perl
# Глава 2. Лексическая область видимости
use strict;
use warnings;

my $message = "снаружи";
{
    my $local = "внутри";
    print "$message, $local\n";
}
print "$message\n";
