#!/usr/bin/env perl
# Глава 9. Решение задачи 9.2: подсчёт слов по файлу
use strict;
use warnings;

my $file = "text.txt";
if (!-e $file) {
    open(my $seed, ">", $file) or die "Не могу создать $file: $!";
    print $seed "Perl is practical. Perl is fast.\n";
    print $seed "Regex is powerful, Perl is fun.\n";
    close($seed);
}

my %freq;
open(my $fh, "<", $file) or die "Не могу открыть: $!";
while (my $line = <$fh>) {
    for my $w ($line =~ /(\w+)/g) {
        $freq{lc $w}++;
    }
}
close($fh);

my @top = (sort { $freq{$b} <=> $freq{$a} } keys %freq)[0 .. 9];
for my $w (@top) {
    printf "%-15s %d\n", $w, $freq{$w};
}
