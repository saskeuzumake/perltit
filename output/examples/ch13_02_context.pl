#!/usr/bin/env perl
use strict;
use warnings;
my @items = (1, 2, 3);
my $count = @items;
my @reverse = reverse @items;
print "count=$count reverse=@reverse\n";
