#!/usr/bin/env perl
# Глава 5. Пример 5: передача по ссылке
use strict;
use warnings;

sub add_item {
    my ($listref, $item) = @_;
    push @$listref, $item;
}

my @list = ("a", "b");
add_item(\@list, "c");
print "@list\n";   # a b c
