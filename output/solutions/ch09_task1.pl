#!/usr/bin/env perl
# Глава 9. Решение задачи 9.1: сумма чисел из файла
use strict;
use warnings;

my $file = "numbers.txt";
if (!-e $file) {
    open(my $seed, ">", $file) or die "Не могу создать $file: $!";
    print $seed "10\n20\n\nabc\n3.5\n";
    close($seed);
}

open(my $fh, "<", $file) or die "Не могу открыть: $!";
my ($sum, $n) = (0, 0);
while (my $line = <$fh>) {
    chomp $line;
    next if $line =~ /^\s*$/;
    if ($line =~ /^-?\d+(?:\.\d+)?$/) {
        $sum += $line;
        $n++;
    } else {
        warn "Пропущено: '$line'\n";
    }
}
close($fh);
printf "Сумма: %g, количество: %d, среднее: %g\n",
    $sum, $n, $n ? $sum / $n : 0;
