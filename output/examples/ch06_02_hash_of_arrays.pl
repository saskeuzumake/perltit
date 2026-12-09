#!/usr/bin/env perl
# Глава 6. Пример 2: хеш массивов (страны и города)
use strict;
use warnings;
use utf8;
binmode STDOUT, ":encoding(UTF-8)";

my %table;
while (my $line = <DATA>) {
    chomp $line;
    my ($city, $country) = split /,\s*/, $line;
    push @{ $table{$country} }, $city;
}

for my $country (sort keys %table) {
    print "$country: ", join(", ", sort @{ $table{$country} }), ".\n";
}

__DATA__
Chicago, USA
Frankfurt, Germany
Berlin, Germany
Washington, USA
Helsinki, Finland
New York, USA
