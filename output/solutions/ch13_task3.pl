#!/usr/bin/env perl
# Глава 13. Решение задачи 13.3: ловушка while (<FH>)
use strict;
use warnings;
use File::Temp qw(tempfile);

my ($tmp, $file) = tempfile(UNLINK => 1);
print $tmp "первая\n0\nтретья\n";
close($tmp);

open(my $fh, "<", $file) or die "Не могу открыть $file: $!";

# defined не превращает строку "0" в ложь
while (defined(my $line = <$fh>)) {
    print "Строка: $line";
}
close($fh) or die "Не могу закрыть $file: $!";
