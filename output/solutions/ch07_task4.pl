#!/usr/bin/env perl
# Глава 7. Решение задачи 7.4: меню и подменю
use strict;
use warnings;

my %menu = (
    File => {
        New  => "Ctrl+N",
        Open => "Ctrl+O",
        Exit => "Ctrl+Q",
    },
    Edit => {
        Copy  => "Ctrl+C",
        Paste => "Ctrl+V",
    },
);

for my $section (sort keys %menu) {
    print "$section\n";
    for my $item (sort keys %{ $menu{$section} }) {
        print "    $item ($menu{$section}{$item})\n";
    }
}
